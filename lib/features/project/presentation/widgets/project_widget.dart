import 'package:app_lnj/features/project/domain/entity/project_entity.dart';
import 'package:app_lnj/shared/style/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProjectWidget extends StatelessWidget {
  const ProjectWidget({required this.project, super.key});
  final ProjectEntity project;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.push('/project/project_description', extra: project);
      },
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.grey[900],
          border: BoxBorder.all(color: Colors.amberAccent),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                child: SizedBox(
                  width: double.infinity,
                  child: Image.network(project.photoUrl, fit: BoxFit.cover),
                ),
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Text(project.title, style: textStyleMedium),
                  Text(project.description, style: textStyleLower),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
