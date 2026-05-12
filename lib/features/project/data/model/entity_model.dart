  import 'package:app_lnj/features/project/domain/entity/project_entity.dart';

  class ProjectModel extends ProjectEntity {
    final String id;

    ProjectModel({
      required this.id,
      required super.title,
      required super.graduation,
      required super.time,
      required super.description,
      required super.photoUrl,
      required super.url,
    });

    factory ProjectModel.fromMap(Map<String, dynamic> map, String id) {
      return ProjectModel(
        id: id,
        title: map['title'] as String,
        graduation: map['graduation'] as String,
        time: map['time'] as String,
        description: map['description'] as String,
        photoUrl: map['photoUrl'] as String,
        url: map['url'] as String,
      );
    }

    Map<String, dynamic> toMap() {
      return {
        'title': title,
        'graduation': graduation,
        'time': time,
        'description': description,
        'photoUrl': photoUrl,
        'url': url,
      };
    }

    ProjectModel copyWith({
      String? title,
      String? graduation,
      String? time,
      String? description,
      String? photoUrl,
      String? url,
    }) {
      return ProjectModel(
        id: id,
        title: title ?? this.title,
        graduation: graduation ?? this.graduation,
        time: time ?? this.time,
        description: description ?? this.description,
        photoUrl: photoUrl ?? this.photoUrl,
        url: url ?? this.url,
      );
    }

    @override
    bool operator ==(covariant ProjectModel other) {
      return identical(this, other) || other.id == id;
    }

    @override
    int get hashCode => id.hashCode;
  }
