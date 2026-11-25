import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nusagizi/features/mother/social/domain/usecases/get_contacts_usecase.dart';
import 'package:nusagizi/features/mother/social/domain/usecases/delete_contact_usecase.dart';
import 'package:nusagizi/features/mother/social/domain/usecases/add_contact_by_friend_code_usecase.dart';
import 'contacts_state.dart';
export 'contacts_state.dart';

class ContactsCubit extends Cubit<ContactsState> {
  final GetContactsUseCase getContactsUseCase;
  final DeleteContactUseCase deleteContactUseCase;
  final AddContactByFriendCodeUseCase addContactByFriendCodeUseCase;

  ContactsCubit({
    required this.getContactsUseCase,
    required this.deleteContactUseCase,
    required this.addContactByFriendCodeUseCase,
  }) : super(ContactsInitial());

  Future<void> fetchContacts() async {
    emit(ContactsLoading());
    final result = await getContactsUseCase();
    result.fold(
      (failure) => emit(ContactsError(failure.message)),
      (contacts) => emit(ContactsLoaded(contacts)),
    );
  }

  Future<void> deleteContact(String contactId) async {
    emit(ContactsDeleteLoading(contactId));
    final result = await deleteContactUseCase(contactId);
    result.fold((failure) => emit(ContactsDeleteError(failure.message)), (_) {
      emit(ContactsDeleteSuccess());
      fetchContacts();
    });
  }

  Future<void> addContactByFriendCode(String friendCode) async {
    emit(ContactsAddLoading());
    final result = await addContactByFriendCodeUseCase(
      friendCode.toUpperCase().trim(),
    );
    result.fold((failure) => emit(ContactsAddError(failure.message)), (
      contactId,
    ) {
      emit(ContactsAddSuccess(contactId));
      fetchContacts();
    });
  }
}
