import 'package:app_lnj/features/concert/domain/usecase/findConcert_usecase.dart';
import 'package:app_lnj/features/concert/presentation/widgets/concert_widget.dart';
import 'package:app_lnj/features/favorite/domain/entity/enum_likr.dart';
import 'package:app_lnj/features/favorite/provider/favorite_provider.dart';
import 'package:app_lnj/features/project/domain/usecase/findProject_usecase.dart';
import 'package:app_lnj/features/project/presentation/widgets/project_widget.dart';
import 'package:app_lnj/features/store/domain/usecase/findPromo_usecase.dart';
import 'package:app_lnj/features/store/presentation/widgets/store_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoriteScreen extends ConsumerStatefulWidget {
  const FavoriteScreen({super.key});

  @override
  ConsumerState<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends ConsumerState<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    final favoritesAsync = ref.watch(favoriteProviderProvider);

    return favoritesAsync.when(
      data: (favorites) {
        return ListView.builder(
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final entity = favorites[index];

            switch (entity.likyType) {
              case EnumLuke.Concert:
                final concertAsync = ref.watch(concertProvider(entity.id));

                return concertAsync.when(
                  data: (concert) {
                    return ConcertWidget(
                      key: ValueKey(concert.id),
                      concert: concert,
                    );
                  },

                  loading: () => CircularProgressIndicator(),

                  error: (e, s) =>
                      Text(e.toString(), style: TextStyle(color: Colors.white)),
                );

              case EnumLuke.Projects:
                final projectAsync = ref.watch(projectProvider(entity.id));

                return projectAsync.when(
                  data: (project) {
                    return ProjectWidget(
                      key: ValueKey(project.id),
                      project: project,
                    );
                  },

                  loading: () => CircularProgressIndicator(),

                  error: (e, s) =>
                      Text(e.toString(), style: TextStyle(color: Colors.white)),
                );

              case EnumLuke.Store:
                final storeAsync = ref.watch(storeProvider(entity.id));

                return storeAsync.when(
                  data: (store) {
                    return StoreWidget(key: ValueKey(store.id), store: store);
                  },

                  loading: () => CircularProgressIndicator(),

                  error: (e, s) =>
                      Text(e.toString(), style: TextStyle(color: Colors.white)),
                );
            }
          },
        );
      },

      error: (e, s) =>
          Text(e.toString(), style: TextStyle(color: Colors.white)),

      loading: () => const Center(child: CircularProgressIndicator()),
    );
  }
}
