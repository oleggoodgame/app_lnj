import 'dart:io';
import 'package:app_lnj/features/project/data/datasources/project_datasources.dart';
import 'package:app_lnj/features/project/data/model/entity_model.dart';
import 'package:app_lnj/features/project/domain/entity/project_entity.dart';
import 'package:app_lnj/features/project/domain/project_domain_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProjectRepository implements ProjectDomainRepository {
  final ProjectDatasources datasources;
  ProjectRepository({required this.datasources});

  @override
  Future<void> addProject(
    String title,
    String graduation,
    String time,
    String description,
    String photoUrl,
    String url,
  ) async {
    try {
      final ref = FirebaseFirestore.instance.collection('projects').doc();
      final model = ProjectModel(
        id: ref.id,
        title: title,
        time: time,
        graduation: graduation,
        description: description,
        photoUrl: photoUrl,
        url: url,
      );
      await datasources.addProject(model);
    } catch (e) {
      throw Exception("Сталась помилка ");
    }
  }

  @override
  Future<List<ProjectEntity>> getProjects() async {
    try {
      return await datasources.getProjects();
    } catch (e) {
      print(e);
      throw Exception('Сталась помилка');
    }
  }

  @override
  Future<String> getUrlImage(File file) async {
    try {
      return await datasources.getUrlImage(file);
    } catch (e) {
      throw Exception('Сталась помилка');
    }
  }

  @override
  Future<ProjectEntity> findProject(String id) async {
    try {
      return await datasources.findConcert(id);
    } catch (e) {
      print('Викликаємо репозиторій');
      throw Exception('Нема такого концерту');
    }
  }
}
