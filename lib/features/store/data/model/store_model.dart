import 'package:app_lnj/features/store/domain/entity/store_entity.dart';

class StoreModel extends StoreEntity {
  StoreModel({
    required super.id,
    required super.name,
    required super.price,
    required super.available,
    required super.photoUrl,
    super.discount,
    required super.description,
  });

  factory StoreModel.fromMap(Map<String, dynamic> map) {
    return StoreModel(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      available: map['available'],
      discount: map['discount'],
      description: map['description'],
      photoUrl: map['photoUrl'],
    );
  }
  factory StoreModel.fromEntity(StoreEntity storeEntity) {
    return StoreModel(
      id: storeEntity.name,
      name: storeEntity.name,
      price: storeEntity.price,
      available: storeEntity.available,
      photoUrl: storeEntity.photoUrl,
      description: storeEntity.description,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'available': available,
      'discount': discount,
      'description': description,
      'photoUrl': photoUrl,
    };
  }

  @override
  String toString() {
    return 'StoreModel(id: $id, name: $name, price: $price, available: $available)';
  }
}
