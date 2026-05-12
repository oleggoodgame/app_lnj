import 'package:app_lnj/features/store/domain/entity/store_entity.dart';
import 'package:app_lnj/shared/style/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class StoreWidget extends StatelessWidget {
  const StoreWidget({required this.store, super.key});
  final StoreEntity store;
  @override
  Widget build(BuildContext context) {
    print("ПОБУДУВАЛО");
    return InkWell(
      onTap: () {
        context.push('/store/store_info', extra: store);
      },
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
                store.available
                    ? (store.discount != null)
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
                  Text('   ${store.name}', style: textStyleMedium),
                  Text(
                    '   ${store.price.toString()}',
                    style: textStyleLower.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
