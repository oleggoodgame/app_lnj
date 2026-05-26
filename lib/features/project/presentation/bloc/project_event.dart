part of 'project_bloc.dart';

abstract class ProjectEvent {}

class ProjectLoad extends ProjectEvent {
  ProjectLoad();
}

class GetPhotoUrl extends ProjectEvent {
  final File file;
  GetPhotoUrl(this.file);
}

class ProjectAdd extends ProjectEvent {
  final String title;
  final String data;
  final String graduation;
  final String time;
  final String url;
  final File photoFile;
  ProjectAdd(this.title, this.data, this.graduation, this.time, this.url, this.photoFile);
}

class ProjectDelete extends ProjectEvent{
  final ProjectEntity projectEntity;
  ProjectDelete({required this.projectEntity});
}