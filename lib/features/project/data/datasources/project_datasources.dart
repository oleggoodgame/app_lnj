import 'dart:io';
import 'package:app_lnj/features/project/data/model/entity_model.dart';
import 'package:app_lnj/features/project/domain/entity/project_entity.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

//  final String title;
//   final String graduation;
//   final String time;
//   final String description;
//   final String photoUrl;
//   final String url;
class ProjectDatasources {
  Future<void> addProject(ProjectModel model) async {
    final ref = FirebaseFirestore.instance.collection('projects').doc(model.id);
    ref.set(model.toMap());
  }

  Future<List<ProjectEntity>> getProjects() async {
    final data = await FirebaseFirestore.instance.collection('projects').get();
    final projects = data.docs.map((g) {
      final maps = g.data();
      final project = ProjectModel.fromMap(maps, g.id);
      return project;
    }).toList();
    return projects;
  }

  Future<String> getUrlImage(File file) async {
    final ref = FirebaseStorage.instance
        .ref()
        .child('projects')
        .child('${file.hashCode}.jpg');
    await ref.putFile(file);
    final url = ref.getDownloadURL();
    return url;
  }

  Future<ProjectEntity> findConcert(String id) async {
    final doc = await FirebaseFirestore.instance
        .collection('projects')
        .doc(id)
        .get();
    final map = doc.data()!;
    return ProjectModel.fromMap(map, id);
  }
}
