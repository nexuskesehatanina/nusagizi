import 'package:equatable/equatable.dart';

abstract class WhatsAppState extends Equatable {
  const WhatsAppState();

  @override
  List<Object> get props => [];
}

class WhatsAppInitial extends WhatsAppState {}

class WhatsAppLoading extends WhatsAppState {}

class WhatsAppSuccess extends WhatsAppState {}

class WhatsAppFailure extends WhatsAppState {
  final String message;

  const WhatsAppFailure({required this.message});

  @override
  List<Object> get props => [message];
}
