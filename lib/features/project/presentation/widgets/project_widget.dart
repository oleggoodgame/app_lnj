import 'package:app_lnj/features/favorite/domain/entity/enum_likr.dart';
import 'package:app_lnj/features/favorite/domain/entity/favorite_entity.dart';
import 'package:app_lnj/features/favorite/provider/favorite_provider.dart';
import 'package:app_lnj/features/profile/presentation/riverpod/profile_riverpod.dart';
import 'package:app_lnj/features/project/domain/entity/project_entity.dart';
import 'package:app_lnj/features/project/presentation/bloc/project_bloc.dart';
import 'package:app_lnj/shared/style/text_styles.dart';
import 'package:app_lnj/shared/widgets/circle_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ProjectWidget extends ConsumerStatefulWidget {
  const ProjectWidget({required this.project, super.key});

  final ProjectEntity project;

  @override
  ConsumerState<ProjectWidget> createState() => _ProjectWidgetState();
}

class _ProjectWidgetState extends ConsumerState<ProjectWidget> {
  bool fifi = false;

  @override
  Widget build(BuildContext context) {
    final accountAsync = ref.watch(profileRiverpodProvider);
    final favoritesAsync = ref.watch(favoriteProviderProvider);

    print("Aboba");

    return accountAsync.when(
      data: (account) {
        final isAdmin = account.isAdmin;
        print(isAdmin);
        final favorites = favoritesAsync.value ?? [];

        final isLiked = favorites.any((e) => e.id == widget.project.id);

        final List<Widget> widgets = [
          CircleButtonWidget(
            color: Colors.redAccent.shade200,
            icon: isLiked ? Icons.favorite : Icons.favorite_border,
            onPressed: () {
              final FavoriteEntity favoriteEntity = FavoriteEntity(
                likyType: EnumLuke.Concert,
                id: widget.project.id,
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
                context.read<ProjectBloc>().add(
                  ProjectDelete(projectEntity: widget.project),
                );
              },
            ),
            CircleButtonWidget(
              color: Colors.yellow,
              icon: Icons.edit,
              onPressed: () {
                context.push('/project/project_edit', extra: widget.project);
              },
            ),
          ],
        ];

        return GestureDetector(
          onTap: () {
            context.push('/project/project_description', extra: widget.project);
          },
          onHorizontalDragEnd: (details) {
            if (details.velocity.pixelsPerSecond.dx > 0) {
              setState(() => fifi = false);
              print("Swipe right");
            } else {
              setState(() => fifi = true);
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
                duration: const Duration(milliseconds: 300),
                transform: Matrix4.translationValues(
                  fifi ? -(widgets.length.toDouble() * 80) : 0,
                  0,
                  0,
                ),
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    border: Border.all(color: Colors.amberAccent),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        flex: 2,
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                          child: SizedBox(
                            width: double.infinity,
                            child: Image.network(
                              widget.project.photoUrl,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Text(widget.project.title, style: textStyleMedium),
                            Text(
                              widget.project.description,
                              style: textStyleLower,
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
