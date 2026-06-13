part of 'settings_bloc.dart';

abstract class SettingsEvent {}

class SettingsDeleteAccountEvent extends SettingsEvent {
  SettingsDeleteAccountEvent();
}

class SettingsSignOutEvent extends SettingsEvent {
  SettingsSignOutEvent();
}

class SettingsUsePromocodEvent extends SettingsEvent {
  final String promo;
  SettingsUsePromocodEvent(this.promo);
}

class OpenLinkEvent extends SettingsEvent {
  final String link;
  OpenLinkEvent(this.link);
}
