import 'package:app_lnj/features/favorite/data/datasource/firebase_dataSource.dart';
import 'package:app_lnj/features/favorite/data/model/favorite_model.dart';
import 'package:app_lnj/features/favorite/data/repository/I_favorite_repository.dart';
import 'package:app_lnj/features/favorite/domain/entity/favorite_entity.dart';

class FavoriteRepository implements IFavoriteRepository {
  final FirebaseDatasource datasource;
  FavoriteRepository({required this.datasource});
  @override
  Future<bool> addFavorite(FavoriteEntity favorite) async {
    print('REPOSITORY');

    try {
      print('REPOSITORY');
      final model = FavoriteModel.fromEntity(favorite);
      return await datasource.updateFavorites(model);
    } catch (e) {
      print(e);
      throw Exception("Помилка додавання");
    }
  }

  @override
  Future<List<FavoriteEntity>> getFavorites() async {
    try {
      return await datasource.getFavorites();
    } catch (e) {
      print(e);
      throw Exception("Помилка в полученні улюбленних");
    }
  }

  @override
  Future<void> removeFavorite(FavoriteEntity favorite) async {
    try {
      final model = FavoriteModel.fromEntity(favorite);

      await datasource.removeFavorite(model);
    } catch (e) {
      print(e);
      throw Exception("Помилка в видалені");
    }
  }
}
