// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ConcertEntity {
  final String id;
  final String data;
  final String title;
  String? url;
  final String photoUrl;
  ConcertEntity({
    required this.id,
    required this.data,
    required this.title,
    this.url,
    required this.photoUrl,
  });

  ConcertEntity copyWith({
    String? id,
    String? data,
    String? title,
    String? url,
    String? photoUrl,
  }) {
    return ConcertEntity(
      id: id ?? this.id,
      data: data ?? this.data,
      title: title ?? this.title,
      url: url ?? this.url,
      photoUrl: photoUrl ?? this.photoUrl,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'data': data,
      'title': title,
      'url': url,
      'photoUrl': photoUrl,
    };
  }

  factory ConcertEntity.fromMap(Map<String, dynamic> map) {
    return ConcertEntity(
      id: map['id'] as String,
      data: map['data'] as String,
      title: map['title'] as String,
      url: map['url'] != null
          ? map['url'] as String
          : 'https://choko.link/LNJprod/action',
      photoUrl: map['photoUrl'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory ConcertEntity.fromJson(String source) =>
      ConcertEntity.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ConcertEntity(id: $id, data: $data, title: $title, url: $url, photoUrl: $photoUrl)';
  }

  @override
  bool operator ==(covariant ConcertEntity other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.data == data &&
        other.title == title &&
        other.url == url &&
        other.photoUrl == photoUrl;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        data.hashCode ^
        title.hashCode ^
        url.hashCode ^
        photoUrl.hashCode;
  }
}
