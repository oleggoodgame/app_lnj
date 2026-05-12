part of 'shosho_bloc.dart';

abstract class ShoshoEvent {}

class SendMessageIdeaEvent extends ShoshoEvent{
  final String message;
  SendMessageIdeaEvent({required this.message});
}

class SendMessageWhoAreYou extends ShoshoEvent{
  final String message;
  SendMessageWhoAreYou({required this.message});
}

class SendMessageWomanOvulation extends ShoshoEvent{
  final String message;
  SendMessageWomanOvulation({required this.message});
}