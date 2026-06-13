import 'dart:async';

import 'package:app_lnj/features/profile/domain/domain_repository_profile.dart';
import 'package:app_lnj/shared/entities/account_entities.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final DomainRepositoryProfile repository;

  ProfileBloc(this.repository) : super(ProfileInitial()) {
    on<LoadProfile>(_onLoadProfile);
    on<UpdateProfile>(_onUpdateProfile);
    on<AddAdmin>(_onAddAdmin);
    on<ChangeUser>(_onChangeUser);
  }

  Future<void> _onLoadProfile(
    LoadProfile event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    try {
      final account = await repository.getCurrentProfile();

      if (account != null) {
        emit(ProfileLoaded(account));
      } else {
        emit(ProfileError("Profile not found"));
      }
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> _onUpdateProfile(
    UpdateProfile event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    try {
      await repository.updateProfile(event.user, event.account);

      emit(ProfileLoaded(event.account));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> _onChangeUser(
    ChangeUser event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());

    try {
      await repository.setUser(event.email);
      emit(ProfileInitial());
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> _onAddAdmin(AddAdmin event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());

    try {
      await repository.setAdmin(event.email);
      emit(ProfileInitial());
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }
}
