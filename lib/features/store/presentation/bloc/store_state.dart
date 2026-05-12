part of 'store_bloc.dart';

abstract class StoreState {}

class StoreLoading extends StoreState {}

class StoreLoaded extends StoreState {
  final List<StoreEntity> stores;
  StoreLoaded({required this.stores});
}

class PhotoLoaded extends StoreState {
  final String photo;
  PhotoLoaded({required this.photo});
}

class StoreInitial extends StoreState {}

class StoreError extends StoreState {
  final String message;

  StoreError(this.message);
}
