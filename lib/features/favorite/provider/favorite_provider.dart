import 'package:app_lnj/core/injections/prject_injection.dart';
import 'package:app_lnj/features/favorite/domain/entity/favorite_entity.dart';
import 'package:app_lnj/features/favorite/domain/repository/favorite_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'favorite_provider.g.dart';

final favoriteRepositoryProvider = Provider<FavoriteRepository>((ref) {
  return getIt<FavoriteRepository>();
});

@riverpod
class FavoriteProvider extends _$FavoriteProvider {
  FavoriteRepository get favoriteRepository =>
      ref.read(favoriteRepositoryProvider);
  @override
  Future<List<FavoriteEntity>> build() async {
    return await favoriteRepository.getFavorites();
  }

  Future<void> removeFavorite(FavoriteEntity favorite) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      await favoriteRepository.removeFavorite(favorite);
      return await favoriteRepository.getFavorites();
    });
  }

  Future<bool> updateFavorites(FavoriteEntity favorite) async {
    final current = state.value ?? [];

    final exists = current.any((e) => e.id == favorite.id);

    if (exists) {
      await favoriteRepository.removeFavorite(favorite);

      state = AsyncData(current.where((e) => e.id != favorite.id).toList());

      return false;
    } else {
      await favoriteRepository.addFavorite(favorite);

      state = AsyncData([...current, favorite]);

      return true;
    }
  }
}
