import 'dart:async';
import 'dart:io';

import 'package:app_lnj/features/project/domain/entity/project_entity.dart';
import 'package:app_lnj/features/project/domain/project_domain_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'project_event.dart';
part 'project_state.dart';

class ProjectBloc extends Bloc<ProjectEvent, ProjectState> {
  final ProjectDomainRepository repository;

  ProjectBloc(this.repository) : super(ProjectInitial()) {
    on<ProjectLoad>(_onLoadProjects);
    on<ProjectAdd>(_onAddProject);
    on<ProjectDelete>(_removeProject);
  }
  Future<void> _onLoadProjects(
    ProjectLoad event,
    Emitter<ProjectState> emit,
  ) async {
    emit(ProjectLoading());
    // print("ГРУЗИМ КОНЦЕРТИ");

    try {
      final projects = await repository.getProjects();
      // print("Концерти з BLOC");
      print(projects);
      emit(ProjectLoaded(projects: projects));
      // print("НАЙШЛИ");
    } catch (e) {
      emit(ProjectError(e.toString()));
    }
  }

  Future<void> _onAddProject(
    ProjectAdd event,
    Emitter<ProjectState> emit,
  ) async {
    emit(ProjectLoading());

    try {
      final urlPhoto = await repository.getUrlImage(event.photoFile);
      await repository.addProject(
        event.title,
        event.graduation,
        event.time,
        event.data,
        urlPhoto,
        urlPhoto,
      );
      final Projects = await repository.getProjects();
      print("Додаємо концерт");

      if (Projects.isEmpty) {
        emit(ProjectLoaded(projects: Projects));
      } else {
        emit(ProjectError("Project not found"));
      }
    } catch (e) {
      emit(ProjectError(e.toString()));
    }
  }

  FutureOr<void> _removeProject(ProjectDelete event, Emitter<ProjectState> emit) {}
}
