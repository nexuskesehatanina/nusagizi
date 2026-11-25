import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nusagizi/features/mother/growth/domain/entities/growth_analyses_entity.dart';
import 'package:nusagizi/features/mother/growth/domain/usecases/get_growth_analyses_usecase.dart';
import 'growth_analyses_state.dart';

class GrowthAnalysesCubit extends Cubit<GrowthAnalysesState> {
  final GetGrowthAnalysesUseCase _useCase;

  // Cache in-memory: hidup selama Cubit hidup (selama GrowthPage terbuka)
  // Key format: "weight_for_age__0-60"
  final Map<String, GrowthAnalysesEntity> _cache = {};

  GrowthAnalysesCubit(this._useCase) : super(GrowthAnalysesInitial());

  String? _activeChild;
  int _generation = 0;
  final Map<String, GrowthAnalysesState> _entries = {};

  GrowthAnalysesState stateFor(String childId, String type, String range) {
    if (childId != _activeChild) return GrowthAnalysesInitial();
    return _entries['${type}__$range'] ?? GrowthAnalysesInitial();
  }

  Future<void> fetch({
    required String childId,
    required String analysisType,
    required String ageRange,
  }) async {
    if (_activeChild != childId) {
      invalidateCache();
      _activeChild = childId;
    }
    final key = '${analysisType}__$ageRange';
    // Cache hit — pakai data tersimpan, tanpa panggil API.
    // Tetap emit snapshot agar widget global seperti StatusCard ikut sinkron.
    if (_cache.containsKey(key)) {
      if (!isClosed && _entries[key] != null) emit(_entries[key]!);
      return;
    }
    if (_entries[key] is GrowthAnalysesLoading ||
        _entries[key] is GrowthAnalysesLoaded) {
      return;
    }
    final generation = _generation;
    _entries[key] = GrowthAnalysesLoading();
    emit(GrowthAnalysesUpdate(++_revision));
    // Emit ulang snapshot state agar BlocBuilder global (StatusCard) ikut berubah.
    emit(_entries[key]!);
    final result = await _useCase(
      GrowthAnalysesParams(
        childId: childId,
        analysisType: analysisType,
        ageRange: ageRange,
      ),
    );
    // Ignore responses from the previous child or before a CRUD refresh.
    if (isClosed || generation != _generation || childId != _activeChild) {
      return;
    }
    result.fold(
      (failure) {
        _entries[key] = GrowthAnalysesError(failure.message);
      },
      (data) {
        _cache[key] = data; // Simpan ke cache
        _entries[key] = GrowthAnalysesLoaded(data);
      },
    );
    emit(GrowthAnalysesUpdate(++_revision));
    // Emit ulang snapshot state agar BlocBuilder global (StatusCard) ikut berubah.
    emit(_entries[key]!);
  }

  int _revision = 0;

  /// Hapus semua cache agar fetch() berikutnya selalu mengambil data terbaru dari API.
  /// Gunakan ini setelah operasi CRUD (tambah/edit data pertumbuhan).
  void invalidateCache() {
    _generation++;
    _cache.clear();
    _entries.clear();
  }
}
