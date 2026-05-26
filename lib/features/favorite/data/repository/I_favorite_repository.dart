import 'package:app_lnj/features/favorite/domain/entity/favorite_entity.dart';

abstract class IFavoriteRepository {
  Future<List<FavoriteEntity>> getFavorites();
  Future<bool> addFavorite(FavoriteEntity coin);
  Future<void> removeFavorite(FavoriteEntity coin);
}
