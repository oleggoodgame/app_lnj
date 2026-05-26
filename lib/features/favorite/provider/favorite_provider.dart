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
    state = const AsyncLoading();

    bool fifi = false;

    print('STATE MANAGMENT');

    state = await AsyncValue.guard(() async {
      print('BEFORE REPOSITORY');

      fifi = await favoriteRepository.addFavorite(favorite);

      print('AFTER REPOSITORY');

      return await favoriteRepository.getFavorites();
    });

    print(state);

    print('After $fifi');

    return fifi;
  }
}
