import 'package:app_lnj/features/favorite/domain/entity/enum_likr.dart';
import 'package:app_lnj/features/favorite/domain/entity/favorite_entity.dart';

class FavoriteModel extends FavoriteEntity {
  
  FavoriteModel({required super.likyType, required super.id});

  factory FavoriteModel.fromMap(Map<String, dynamic> map) {
    return FavoriteModel(
      id: map['id'] ?? '',
      likyType: EnumLuke.values.firstWhere((e) => e.name == map['likyType']),
    );
  }
  factory FavoriteModel.fromEntity(FavoriteEntity entity) {
    return FavoriteModel(id: entity.id, likyType: entity.likyType);
  }
  Map<String, dynamic> toMap() {
    return {'id': id, 'likyType': likyType.name};
  }
}
