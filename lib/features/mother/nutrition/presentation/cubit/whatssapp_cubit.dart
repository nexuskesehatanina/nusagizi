import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nusagizi/features/mother/nutrition/domain/usecases/send_whatsapp_message_usecase.dart';
import 'package:nusagizi/features/mother/nutrition/presentation/cubit/whatssapp_state.dart';

class WhatsAppCubit extends Cubit<WhatsAppState> {
  final SendWhatsAppMessageUseCase sendWhatsAppMessageUseCase;

  WhatsAppCubit({required this.sendWhatsAppMessageUseCase})
    : super(WhatsAppInitial());

  Future<void> sendMessage({
    required String phoneNumber,
    required String message,
  }) async {
    emit(WhatsAppLoading());

    final result = await sendWhatsAppMessageUseCase(
      phoneNumber: phoneNumber,
      message: message,
    );

    result.fold(
      (failure) => emit(WhatsAppFailure(message: failure.message)),
      (_) => emit(WhatsAppSuccess()),
    );
  }
}
