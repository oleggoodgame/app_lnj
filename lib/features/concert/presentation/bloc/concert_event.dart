// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'concert_bloc.dart';

abstract class ConcertEvent {}

class ConcertLoad extends ConcertEvent {
  ConcertLoad();
}

class GetPhotoUrl extends ConcertEvent {
  final File file;
  GetPhotoUrl(this.file);
}

class ConcertAdd extends ConcertEvent {
  final String title;
  final String data;

  final String url;
  final File photoFile;
  ConcertAdd(this.title, this.data, this.url, this.photoFile);
}
