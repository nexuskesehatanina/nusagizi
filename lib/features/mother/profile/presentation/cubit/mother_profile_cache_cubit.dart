import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:nusagizi/features/mother/profile/data/models/mother_profile_model.dart';
import 'package:nusagizi/features/mother/profile/domain/entities/mother_profile_entity.dart';
import 'package:nusagizi/features/mother/profile/domain/usecases/get_mother_profile_usecase.dart';

class MotherProfileCacheCubit extends HydratedCubit<MotherProfileEntity?> {
  final GetMotherProfileUseCase getMotherProfileUseCase;
  bool _isFetching = false;

  MotherProfileCacheCubit({required this.getMotherProfileUseCase})
    : super(null);

  void save(MotherProfileEntity profile) {
    if (!isClosed) emit(profile);
  }

  @override
  Future<void> clear() async {
    await super.clear();
    if (!isClosed) emit(null);
  }

  Future<void> fetchIfEmpty() async {
    if (state != null || _isFetching) return;
    _isFetching = true;

    try {
      final result = await getMotherProfileUseCase();
      result.fold((failure) {}, (profile) {
        final cacheData = MotherProfileModel.fromEntity(profile);
        if (!isClosed) emit(cacheData);
      });
    } finally {
      _isFetching = false;
    }
  }

  Future<void> refresh() async {
    if (_isFetching) return;
    _isFetching = true;

    try {
      final result = await getMotherProfileUseCase();
      result.fold((failure) {}, (profile) {
        final cacheData = MotherProfileModel.fromEntity(profile);
        if (!isClosed) emit(cacheData);
      });
    } finally {
      _isFetching = false;
    }
  }

  @override
  MotherProfileEntity? fromJson(Map<String, dynamic> json) {
    try {
      if (json.containsKey('profile') && json['profile'] != null) {
        return MotherProfileModel.fromJson(
          Map<String, dynamic>.from(json['profile'] as Map),
        );
      }
    } catch (_) {}
    return null;
  }

  @override
  Map<String, dynamic>? toJson(MotherProfileEntity? state) {
    if (state == null) return null;
    final model = state is MotherProfileModel
        ? state
        : MotherProfileModel.fromEntity(state);
    return {'profile': model.toJson()};
  }
}
