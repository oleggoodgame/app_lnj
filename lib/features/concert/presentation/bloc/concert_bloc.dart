import 'dart:io';

import 'package:app_lnj/features/concert/domain/domain_repository_concert.dart';
import 'package:app_lnj/features/concert/domain/entity/concert_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'concert_state.dart';
part 'concert_event.dart';

class ConcertBloc extends Bloc<ConcertEvent, ConcertState> {
  final DomainRepositoryConcert repository;

  ConcertBloc(this.repository) : super(ConcertInitial()) {
    print("BLOC WORK");
    on<ConcertLoad>(_onLoadConcerts);
    on<ConcertAdd>(_onAddConcert);
  }

  Future<void> _onLoadConcerts(
    ConcertLoad event,
    Emitter<ConcertState> emit,
  ) async {
    emit(ConcertLoading());
    print("ГРУЗИМ КОНЦЕРТИ");

    try {
      final concerts = await repository.getConcerts();
      print("Концерти з BLOC");
      print(concerts);
      emit(ConcertLoaded(concerts: concerts));
      print("НАЙШЛИ");
    } catch (e) {
      emit(ConcertError(e.toString()));
    }
  }

  Future<void> _onAddConcert(
    ConcertAdd event,
    Emitter<ConcertState> emit,
  ) async {
    emit(ConcertLoading());

    try {
      final urlPhoto = await repository.getUrlImage(event.photoFile);
      await repository.addConcert(event.title, event.data, event.url, urlPhoto);
      final concerts = await repository.getConcerts();
      print("Додаємо концерт");
      emit(ConcertLoaded(concerts: concerts));
      print("Ну я викликався ConcertLoaded");
      
    } catch (e) {
      emit(ConcertError(e.toString()));
    }
    print("Після цього вже нічо нема");
  }

  // Future<void> _onGetImageUrl(
  //   GetPhotoUrl event,
  //   Emitter<ConcertState> emit,
  // ) async {
  //   emit(ConcertLoading());

  //   try {
  //     final url = await repository.getUrlImage(event.file);

  //     if (url.isEmpty) {
  //       emit(PhotoLoaded(photo: url));
  //     } else {
  //       emit(ConcertError("url not found"));
  //     }
  //   } catch (e) {
  //     emit(ConcertError(e.toString()));
  //   }
  // }
}
