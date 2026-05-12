import 'dart:async';
import 'package:app_lnj/features/shoho/domain/usecase/send_message_idea_use_case.dart';
import 'package:app_lnj/features/shoho/domain/usecase/send_message_woman_ovulation_usecase.dart';
import 'package:app_lnj/features/shoho/domain/usecase/sned_message_whoareyou_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'shosho_event.dart';
part 'shosho_state.dart';

class ShoshoBloc extends Bloc<ShoshoEvent, ShoshoState> {
  final SendMessageIdeaUseCase sendMessageIdeaUseCase;
  final SendMessageWhoAreYouUseCase sendMessageWhoAreYouUseCase;
  final SendMessageWomanOvulationUsecase sendMessageWomanOvulationUsecase;

  ShoshoBloc({
    required this.sendMessageIdeaUseCase,
    required this.sendMessageWhoAreYouUseCase,
    required this.sendMessageWomanOvulationUsecase,
  }) : super(ShoShoIntial()) {
    on<SendMessageIdeaEvent>(_onSendIdea);
    on<SendMessageWhoAreYou>(_onSendWhoAreYou);
    on<SendMessageWomanOvulation>(_onSendWomanOvulation);
  }

  FutureOr<void> _onSendIdea(
    SendMessageIdeaEvent event,
    Emitter<ShoshoState> emit,
  ) async {
    try {
      await sendMessageIdeaUseCase.call(event.message);

      emit(ShoShoSendMessage());
    } catch (e) {
      emit(ShoShoError(e.toString()));
    }
  }

  FutureOr<void> _onSendWhoAreYou(
    SendMessageWhoAreYou event,
    Emitter<ShoshoState> emit,
  ) async {
    try {
      await sendMessageWhoAreYouUseCase.call(event.message);

      emit(ShoShoSendMessage());
    } catch (e) {
      emit(ShoShoError(e.toString()));
    }
  }

  FutureOr<void> _onSendWomanOvulation(
    SendMessageWomanOvulation event,
    Emitter<ShoshoState> emit,
  ) async {
    try {
      await sendMessageWomanOvulationUsecase.call(event.message);

      emit(ShoShoSendMessage());
    } catch (e) {
      emit(ShoShoError(e.toString()));
    }
  }
}
