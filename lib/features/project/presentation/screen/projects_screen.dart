import 'package:app_lnj/features/project/domain/entity/project_entity.dart';
import 'package:app_lnj/features/project/presentation/bloc/project_bloc.dart';
import 'package:app_lnj/features/project/presentation/widgets/project_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProjectsScreen extends ConsumerStatefulWidget {
  const ProjectsScreen({super.key});

  @override
  ConsumerState<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends ConsumerState<ProjectsScreen> {
  List<ProjectEntity> Projects = [];
  @override
  void initState() {
    super.initState();
    context.read<ProjectBloc>().add(ProjectLoad());
  }

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<ProjectBloc, ProjectState>(
      listener: (context, state) {
        if (state is ProjectError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        if (state is ProjectLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ProjectLoaded) {
          final projects = state.projects;
          print('Загрузило');
          if (projects.isEmpty) {
            return const Center(child: Text("LIST IS EMPTY"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: projects.length,
            itemBuilder: (_, i) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ProjectWidget(project: projects[i]),
              );
            },
          );
        }

        if (state is ProjectError) {
          print(state.message);
          return Center(child: Text("Error: ${state.message}"));
        }

        return const SizedBox(); // fallback
      },
    );
  }
}
