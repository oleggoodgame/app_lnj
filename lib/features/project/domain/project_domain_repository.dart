import 'dart:io';

import 'package:app_lnj/features/project/domain/entity/project_entity.dart';

abstract class ProjectDomainRepository {
  Future<void> addProject(
    String title,
    String graduation,
    String time,
    String description,
    String photoUrl,
    String url,
  );
  Future<List<ProjectEntity>> getProjects();
  // Future<void> deleteProhect(ConcertEntity concert);
  Future<String> getUrlImage(File file);
  Future<ProjectEntity> findProject(String id);
}
