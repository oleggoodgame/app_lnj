import 'package:app_lnj/features/favorite/domain/entity/enum_likr.dart';
import 'package:app_lnj/features/favorite/domain/entity/favorite_entity.dart';
import 'package:app_lnj/features/favorite/provider/favorite_provider.dart';
import 'package:app_lnj/features/store/domain/entity/store_entity.dart';
import 'package:app_lnj/features/store/presentation/bloc/store_bloc.dart';
import 'package:app_lnj/shared/style/text_styles.dart';
import 'package:app_lnj/shared/widgets/circle_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class StoreWidget extends ConsumerStatefulWidget {
  const StoreWidget({required this.store, super.key});
  final StoreEntity store;

  @override
  ConsumerState<StoreWidget> createState() => _StoreWidgetState();
}

class _StoreWidgetState extends ConsumerState<StoreWidget> {
  bool fifi = false;

  @override
  Widget build(BuildContext context) {
    print("ПОБУДУВАЛО");
    final List<Widget> widgets = [
      CircleButtonWidget(
        color: Colors.redAccent.shade200,
        icon:
            ref.watch(favoriteProviderProvider).value?.any((element) {
                  return element.id == widget.store.id;
                }) ??
                false
            ? Icons.favorite
            : Icons.favorite_border,
        onPressed: () {
          final FavoriteEntity favoriteEntity = FavoriteEntity(
            likyType: EnumLuke.Concert,
            id: widget.store.id,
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
          context.read<StoreBloc>().add(StoreDelete(widget.store));
        },
      ),

      CircleButtonWidget(
        color: Colors.yellow,
        icon: Icons.edit,
        onPressed: () {
          context.push('/concerts/edit_store', extra: widget.store);
        },
      ),
    ];
    return GestureDetector(
      onTap: () {
        context.push('/store/store_info', extra: widget.store);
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
              constraints: const BoxConstraints(maxWidth: 300),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                border: BoxBorder.all(color: Colors.amberAccent),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    alignment: Alignment.centerRight,

                    children: [
                      AspectRatio(
                        aspectRatio: 3 / 4,
                        child: ClipRRect(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                          child: Image.network(
                            "https://firebasestorage.googleapis.com/v0/b/lnj-project-ef0dd.firebasestorage.app/o/store%2FSSSSSSSSSSSSS.webp?alt=media&token=30f50485-9ec1-4f10-81d0-d881e0b5325d",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      widget.store.available
                          ? (widget.store.discount != null)
                                ? Positioned(
                                    bottom: 8,
                                    left: 8,
                                    child: Container(
                                      color: Colors.grey[900],
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      child: const Text(
                                        "Є знижка чК",
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                  )
                                : Positioned(child: SizedBox())
                          : Positioned(
                              bottom: 8,
                              left: 8,
                              child: Container(
                                color: Colors.grey[900],
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                child: const Text(
                                  "Немає в наявності",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                    ],
                  ),

                  Container(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('   ${widget.store.name}', style: textStyleMedium),
                        Text(
                          '   ${widget.store.price.toString()}',
                          style: textStyleLower.copyWith(color: Colors.white),
                        ),
                      ],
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
