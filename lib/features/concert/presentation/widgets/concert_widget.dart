import 'package:app_lnj/features/concert/domain/entity/concert_entity.dart';
import 'package:app_lnj/features/concert/presentation/bloc/concert_bloc.dart';
import 'package:app_lnj/features/favorite/domain/entity/enum_likr.dart';
import 'package:app_lnj/features/favorite/domain/entity/favorite_entity.dart';
import 'package:app_lnj/features/favorite/provider/favorite_provider.dart';
import 'package:app_lnj/features/profile/presentation/riverpod/profile_riverpod.dart';
import 'package:app_lnj/shared/widgets/circle_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

class ConcertWidget extends ConsumerStatefulWidget {
  const ConcertWidget({super.key, required this.concert});

  final ConcertEntity concert;

  @override
  ConsumerState<ConcertWidget> createState() => _ConcertWidgetState();
}

class _ConcertWidgetState extends ConsumerState<ConcertWidget> {
  bool fifi = false;

  @override
  Widget build(BuildContext context) {
    final accountAsync = ref.watch(profileRiverpodProvider);
    final favoritesAsync = ref.watch(favoriteProviderProvider);

    return accountAsync.when(
      data: (account) {
        final isAdmin = account.isAdmin;
        final favorites = favoritesAsync.value ?? [];

        final isLiked = favorites.any((e) => e.id == widget.concert.id);

        final List<Widget> widgets = [
          CircleButtonWidget(
            color: Colors.redAccent.shade200,
            icon: isLiked ? Icons.favorite : Icons.favorite_border,
            onPressed: () {
              final FavoriteEntity favoriteEntity = FavoriteEntity(
                likyType: EnumLuke.Concert,
                id: widget.concert.id,
              );

              ref
                  .read(favoriteProviderProvider.notifier)
                  .updateFavorites(favoriteEntity);
            },
          ),
          if (isAdmin) ...[
            CircleButtonWidget(
              color: Colors.red,
              icon: Icons.delete,
              onPressed: () {
                context.read<ConcertBloc>().add(ConcertDelete(widget.concert));
              },
            ),

            CircleButtonWidget(
              color: Colors.yellow,
              icon: Icons.edit,
              onPressed: () {
                context.push('/concerts/edit_concert', extra: widget.concert);
              },
            ),
          ],
          // CircleButtonWidget(
          //   color: Colors.red,
          //   icon: Icons.delete,
          //   onPressed: () {
          //     context.read<ConcertBloc>().add(ConcertDelete(widget.concert));
          //   },
          // ),

          // CircleButtonWidget(
          //   color: Colors.yellow,
          //   icon: Icons.edit,
          //   onPressed: () {
          //     context.push('/concerts/edit_concert', extra: widget.concert);
          //   },
          // ),
        ];
        print((widgets.length.toDouble() * 80).toString());
        return GestureDetector(
          onTap: () async {
            final uri = Uri(scheme: 'mailto', path: widget.concert.url);

            if (!await canLaunchUrl(uri)) return;

            await launchUrl(uri, mode: LaunchMode.inAppWebView);
          },
          onHorizontalDragEnd: (details) {
            if (details.velocity.pixelsPerSecond.dx > 0) {
              setState(() => fifi = false);
            } else {
              setState(() => fifi = true);
            }
          },
          child: Stack(
            alignment: Alignment.centerRight,
            children: [
              if (fifi)
                SizedBox(
                  width: widgets.length.toDouble() * 80,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: widgets,
                  ),
                ),

              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                transform: Matrix4.translationValues(
                  fifi ? -((widgets.length.toDouble() * 80)) : 0,
                  0,
                  0,
                ),
                child: Container(
                  height: 200,
                  width: 400,
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    border: Border.all(color: Colors.amberAccent),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: ClipRRect(
                          borderRadius: const BorderRadius.horizontal(
                            left: Radius.circular(20),
                          ),
                          child: Image.network(widget.concert.photoUrl),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Align(
                          alignment: Alignment.topCenter,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              children: [
                                Text(
                                  widget.concert.title,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.amber,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  widget.concert.data,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.blue,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 50),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },

      loading: () => const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      ),

      error: (e, _) =>
          SizedBox(height: 200, child: Center(child: Text("Error: $e"))),
    );
  }
}
