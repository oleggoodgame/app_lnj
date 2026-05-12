part of 'concert_bloc.dart';

abstract class ConcertState {}

class ConcertLoading extends ConcertState {}

class ConcertLoaded extends ConcertState {
  final List<ConcertEntity> concerts;
  ConcertLoaded({required this.concerts});
}

class PhotoLoaded extends ConcertState {
  final String photo;
  PhotoLoaded({required this.photo});
}

class ConcertInitial extends ConcertState {}

class ConcertError extends ConcertState {
  final String message;

  ConcertError(this.message);
}
