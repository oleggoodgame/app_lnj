part of 'store_bloc.dart';

abstract class StoreEvent {}

class StoreLoad extends StoreEvent {
  StoreLoad();
}

class GetPhotoUrl extends StoreEvent {
  final File file;
  GetPhotoUrl(this.file);
}

class StoreAdd extends StoreEvent {
  final String name;
  final int price;
  final bool available;
  final int? discount;
  final String description;
  final File photoUrl;
  StoreAdd({
    required this.name,
    required this.price,
    required this.available,
    this.discount,
    required this.description,
    required this.photoUrl,
  });
}

class StoreDelete extends StoreEvent {
  final StoreEntity storeEntity;
  StoreDelete(this.storeEntity);
}
