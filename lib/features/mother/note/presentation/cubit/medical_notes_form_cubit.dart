import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nusagizi/features/mother/home/domain/entities/child_header_entity.dart';
import 'package:nusagizi/features/mother/note/domain/entities/priority_item_entity.dart';
import 'package:nusagizi/features/mother/note/presentation/cubit/medical_notes_form_state.dart';

class MedicalNoteFormCubit extends Cubit<MedicalNoteFormState> {
  MedicalNoteFormCubit() : super(const MedicalNoteFormState());

  // Section 1
  void selectChild(ChildHeaderEntity child) {
    emit(state.copyWith(selectedChild: child));
  }

  void setDoctorName(String value) {
    emit(state.copyWith(doctorName: value));
  }

  void setStrNumber(String value) {
    emit(state.copyWith(strNumber: value));
  }

  // Section 2
  void setPeriodStart(DateTime date) {
    emit(state.copyWith(periodStart: date));
  }

  void setPeriodEnd(DateTime date) {
    emit(state.copyWith(periodEnd: date));
  }

  void setCalories(double value) {
    emit(state.copyWith(calories: value < 0 ? 0 : value));
  }

  void setProtein(double value) {
    emit(state.copyWith(protein: value < 0 ? 0 : value));
  }

  void setFat(double value) {
    emit(state.copyWith(fat: value < 0 ? 0 : value));
  }

  void setCarbs(double value) {
    emit(state.copyWith(carbs: value < 0 ? 0 : value));
  }

  void addTexture(String value) {
    final trimmed = value.trim();
    if (trimmed.isNotEmpty && !state.textures.contains(trimmed)) {
      emit(state.copyWith(textures: [...state.textures, trimmed]));
    }
  }

  void removeTexture(String item) {
    emit(
      state.copyWith(textures: state.textures.where((t) => t != item).toList()),
    );
  }

  void updateTextures(List<String> textures) {
    emit(state.copyWith(textures: textures));
  }

  // Section 3
  void addPriorityIngredient(PriorityItemEntity item) {
    emit(
      state.copyWith(priorityIngredients: [...state.priorityIngredients, item]),
    );
  }

  void removePriorityIngredient(String id) {
    emit(
      state.copyWith(
        priorityIngredients: state.priorityIngredients
            .where((i) => i.id != id)
            .toList(),
      ),
    );
  }

  void incrementPriorityIngredient(String id) {
    final items = state.priorityIngredients.map((item) {
      if (item.id == id) {
        return item.copyWith(quantity: item.quantity + 1);
      }
      return item;
    }).toList();
    emit(state.copyWith(priorityIngredients: items));
  }

  void decrementPriorityIngredient(String id) {
    final items = state.priorityIngredients.map((item) {
      if (item.id == id && item.quantity > 0) {
        return item.copyWith(quantity: item.quantity - 1);
      }
      return item;
    }).toList();
    emit(state.copyWith(priorityIngredients: items));
  }

  void updatePriorityIngredients(List<PriorityItemEntity> items) {
    emit(state.copyWith(priorityIngredients: items));
  }

  void addPriorityCookingMethod(PriorityItemEntity item) {
    emit(
      state.copyWith(
        priorityCookingMethods: [...state.priorityCookingMethods, item],
      ),
    );
  }

  void removePriorityCookingMethod(String id) {
    emit(
      state.copyWith(
        priorityCookingMethods: state.priorityCookingMethods
            .where((i) => i.id != id)
            .toList(),
      ),
    );
  }

  void incrementPriorityCookingMethod(String id) {
    final items = state.priorityCookingMethods.map((item) {
      if (item.id == id) {
        return item.copyWith(quantity: item.quantity + 1);
      }
      return item;
    }).toList();
    emit(state.copyWith(priorityCookingMethods: items));
  }

  void decrementPriorityCookingMethod(String id) {
    final items = state.priorityCookingMethods.map((item) {
      if (item.id == id && item.quantity > 0) {
        return item.copyWith(quantity: item.quantity - 1);
      }
      return item;
    }).toList();
    emit(state.copyWith(priorityCookingMethods: items));
  }

  void updatePriorityCookingMethods(List<PriorityItemEntity> items) {
    emit(state.copyWith(priorityCookingMethods: items));
  }

  // Section 4
  void addProhibition(String value) {
    final trimmed = value.trim();
    if (trimmed.isNotEmpty && !state.prohibitions.contains(trimmed)) {
      emit(state.copyWith(prohibitions: [...state.prohibitions, trimmed]));
    }
  }

  void removeProhibition(String item) {
    emit(
      state.copyWith(
        prohibitions: state.prohibitions.where((p) => p != item).toList(),
      ),
    );
  }

  void updateProhibitions(List<String> prohibitions) {
    emit(state.copyWith(prohibitions: prohibitions));
  }

  void addSpice(String value) {
    final trimmed = value.trim();
    if (trimmed.isNotEmpty && !state.spices.contains(trimmed)) {
      emit(state.copyWith(spices: [...state.spices, trimmed]));
    }
  }

  void removeSpice(String item) {
    emit(state.copyWith(spices: state.spices.where((s) => s != item).toList()));
  }

  void updateSpices(List<String> spices) {
    emit(state.copyWith(spices: spices));
  }

  void addCookingMethod(String value) {
    final trimmed = value.trim();
    if (trimmed.isNotEmpty && !state.cookingMethods.contains(trimmed)) {
      emit(state.copyWith(cookingMethods: [...state.cookingMethods, trimmed]));
    }
  }

  void removeCookingMethod(String item) {
    emit(
      state.copyWith(
        cookingMethods: state.cookingMethods.where((c) => c != item).toList(),
      ),
    );
  }

  void updateCookingMethods(List<String> cookingMethods) {
    emit(state.copyWith(cookingMethods: cookingMethods));
  }

  // Section 5
  void setSugarLimit(String value) {
    emit(state.copyWith(sugarLimit: value));
  }

  void setSaltLimit(String value) {
    emit(state.copyWith(saltLimit: value));
  }

  void setFluidLimit(int value) {
    emit(state.copyWith(fluidLimit: value < 0 ? 0 : value));
  }

  void incrementFluidLimit() {
    final currentValue = state.fluidLimit ?? 0;
    emit(state.copyWith(fluidLimit: currentValue + 100));
  }

  void decrementFluidLimit() {
    final currentValue = state.fluidLimit ?? 0;
    final newValue = currentValue - 100;
    emit(state.copyWith(fluidLimit: newValue < 0 ? 0 : newValue));
  }

  void setInterventionGoal(String value) {
    emit(state.copyWith(interventionGoal: value));
  }

  void setEvaluationDate(DateTime date) {
    emit(state.copyWith(evaluationDate: date));
  }

  void setEvaluationTarget(String value) {
    emit(state.copyWith(evaluationTarget: value));
  }

  void prefillData({
    ChildHeaderEntity? selectedChild,
    String? doctorName,
    String? strNumber,
    DateTime? periodStart,
    DateTime? periodEnd,
    double? calories,
    double? protein,
    double? fat,
    double? carbs,
    List<String>? textures,
    List<PriorityItemEntity>? priorityIngredients,
    List<PriorityItemEntity>? priorityCookingMethods,
    List<String>? prohibitions,
    List<String>? spices,
    List<String>? cookingMethods,
    String? sugarLimit,
    String? saltLimit,
    int? fluidLimit,
    String? interventionGoal,
    DateTime? evaluationDate,
    String? evaluationTarget,
  }) {
    emit(
      MedicalNoteFormState(
        selectedChild: selectedChild,
        doctorName: doctorName ?? '',
        strNumber: strNumber ?? '',
        periodStart: periodStart,
        periodEnd: periodEnd,
        textures: textures ?? [],
        calories: calories ?? 0.0,
        protein: protein ?? 0.0,
        fat: fat ?? 0.0,
        carbs: carbs ?? 0.0,
        priorityIngredients: priorityIngredients ?? [],
        priorityCookingMethods: priorityCookingMethods ?? [],
        prohibitions: prohibitions ?? [],
        spices: spices ?? [],
        cookingMethods: cookingMethods ?? [],
        sugarLimit: sugarLimit,
        saltLimit: saltLimit,
        fluidLimit: fluidLimit,
        interventionGoal: interventionGoal ?? '',
        evaluationDate: evaluationDate,
        evaluationTarget: evaluationTarget ?? '',
      ),
    );
  }

  void reset() {
    emit(const MedicalNoteFormState());
  }
}
