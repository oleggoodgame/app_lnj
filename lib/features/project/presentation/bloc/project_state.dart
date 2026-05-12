part of 'project_bloc.dart';

abstract class ProjectState {}

class ProjectLoading extends ProjectState {}

class ProjectLoaded extends ProjectState {
  final List<ProjectEntity> projects;
  ProjectLoaded({required this.projects});
}

class PhotoLoaded extends ProjectState {
  final String photo;
  PhotoLoaded({required this.photo});
}

class ProjectInitial extends ProjectState {}

class ProjectError extends ProjectState {
  final String message;

  ProjectError(this.message);
}
