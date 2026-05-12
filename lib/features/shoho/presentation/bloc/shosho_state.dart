part of 'shosho_bloc.dart';

abstract class ShoshoState {}

class ShoShoIntial extends ShoshoState {}

class ShoShoLoading extends ShoshoState {}

class ShoShoMessage extends ShoshoState {
  // final Account account;

  // ShoShoMessage(this.account);
}

class ShoShoSendMessage extends ShoshoState {}

class ShoShoError extends ShoshoState {
  final String message;

  ShoShoError(this.message);
}
