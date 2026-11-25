part of 'child_profile_form_cubit.dart';

abstract class ChildProfileFormState {}

class ChildProfileFormInitial extends ChildProfileFormState {}

class ChildProfileFormLoading extends ChildProfileFormState {}

class ChildProfileFormSuccess extends ChildProfileFormState {}

class ChildProfileFormFailure extends ChildProfileFormState {
  final String message;

  ChildProfileFormFailure({required this.message});
}

class ChildProfileFormDeleteSuccess extends ChildProfileFormState {
  final String childId;

  ChildProfileFormDeleteSuccess({required this.childId});
}
