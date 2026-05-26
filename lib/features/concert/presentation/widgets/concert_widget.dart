import 'package:app_lnj/features/concert/domain/entity/concert_entity.dart';
import 'package:app_lnj/features/concert/presentation/bloc/concert_bloc.dart';
import 'package:app_lnj/features/favorite/domain/entity/enum_likr.dart';
import 'package:app_lnj/features/favorite/domain/entity/favorite_entity.dart';
import 'package:app_lnj/features/favorite/provider/favorite_provider.dart';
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
  List<FavoriteEntity> favorites = [];

  @override
  Widget build(BuildContext context) {
    favorites = ref.watch(favoriteProviderProvider).value ?? [];
    final List<Widget> widgets = [
      CircleButtonWidget(
        color: Colors.redAccent.shade200,
        icon:
            ref.watch(favoriteProviderProvider).value?.any((element) {
                  return element.id == widget.concert.id;
                }) ??
                false
            ? Icons.favorite
            : Icons.favorite_border,
        onPressed: () {
          final FavoriteEntity favoriteEntity = FavoriteEntity(
            likyType: EnumLuke.Concert,
            id: widget.concert.id,
          );
          print(
            ref.watch(favoriteProviderProvider).value!.map((e) {
              print(e.id);
              print(e.likyType);
            }),
          );
          ref
              .watch(favoriteProviderProvider.notifier)
              .updateFavorites(favoriteEntity);
          // print(
          //   favorites.map((e) {
          //     print('e');
          //     print(e.toString());
          //   }),
          // );
          // // if(fifi){

          // }
        },
      ),

      CircleButtonWidget(
        color: Colors.red.shade900,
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
    ];
    return GestureDetector(
      onTap: () async {
        final uri = Uri(scheme: 'mailto', path: widget.concert.url);

        if (!await canLaunchUrl(uri)) return;

        await launchUrl(uri, mode: LaunchMode.inAppWebView);
      },
      onHorizontalDragEnd: (details) {
        if (details.velocity.pixelsPerSecond.dx > 0) {
          setState(() {
            fifi = false;
          });
          print("Swipe right");
        } else {
          setState(() {
            fifi = true;
          });

          print("Swipe left");
        }
      },
      child: Stack(
        alignment: Alignment.centerRight,

        children: [
          if (fifi)
            SizedBox(
              width: 240,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: widgets,
              ),
            ),

          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            transform: Matrix4.translationValues(
              fifi ? -(widgets.length.toDouble() * 80) : 0,
              0,
              0,
            ),

            child: Container(
              height: 200,
              width: 400,
              decoration: BoxDecoration(
                color: Colors.grey[900],
                border: BoxBorder.all(color: Colors.amberAccent),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: ClipRRect(
                      borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(20),
                      ),
                      // child: Image.asset(
                      //   "assets/icons/lnj_icon1.png",
                      //   fit: BoxFit.cover,
                      //   height: double.infinity,
                      // ),
                      child: Image.network(widget.concert.photoUrl),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Align(
                      alignment: AlignmentGeometry.topCenter,
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Text(
                              widget.concert.title,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.amber,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Spacer(),
                            Text(
                              widget.concert.data,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 50),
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
  }
}
