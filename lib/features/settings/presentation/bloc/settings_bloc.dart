import 'dart:async';
import 'package:app_lnj/features/auth/domain/usecases/delete_user_case.dart';
import 'package:app_lnj/features/settings/domain/usecase/link_usecase.dart';
import 'package:app_lnj/features/store/domain/usecase/usepromo_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final DeleteAccount deleteAccount;
  final UsepromoUsecase usePromo;
  final LinkUsecase linkUse;
  SettingsBloc({
    required this.deleteAccount,
    required this.usePromo,
    required this.linkUse,
  }) : super(SettingsIntial()) {
    on<SettingsDeleteAccountEvent>(_deleteAccount);
    on<SettingsUsePromocodEvent>(_usePromo);
    on<OpenLinkEvent>(_openLink);
    on<SettingsSignOutEvent>(_onsignOut);
  }

  Future<void> _deleteAccount(
    SettingsDeleteAccountEvent event,
    Emitter<SettingsState> emit,
  ) async {
    emit(SettingsLoading());

    try {
      await deleteAccount();
      emit(SettingsSuccesful());
    } catch (e) {
      emit(SettingsError(e.toString()));
    }
  }

  Future<void> _usePromo(
    SettingsUsePromocodEvent event,
    Emitter<SettingsState> emit,
  ) async {
    emit(SettingsLoading());
    try {
      await usePromo(event.promo);
      emit(SettingsSuccesful());
    } catch (e) {
      emit(SettingsError(e.toString()));
    }
  }

  Future<void> _openLink(
    OpenLinkEvent event,
    Emitter<SettingsState> emit,
  ) async {}

  Future<void> _onsignOut(
    SettingsSignOutEvent event,
    Emitter<SettingsState> emit,
  ) async {}
}
