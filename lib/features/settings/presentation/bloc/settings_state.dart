part of 'settings_bloc.dart';

abstract class SettingsState {}

class SettingsIntial extends SettingsState {}

class SettingsLoading extends SettingsState {}

class SettingsError extends SettingsState {
  final String message;
  SettingsError(this.message);
}

class SettingsSuccesful extends SettingsState{
  
}
