import 'package:app_lnj/features/project/domain/entity/project_entity.dart';
import 'package:app_lnj/features/project/presentation/widgets/youtube_button.dart';
import 'package:app_lnj/shared/style/text_styles.dart';
import 'package:flutter/material.dart';

class ProjectDescriptionScreen extends StatefulWidget {
  const ProjectDescriptionScreen(this.project, {super.key});
  final ProjectEntity project;
  @override
  State<ProjectDescriptionScreen> createState() =>
      _ProjectDescriptionScreenState();
}

class _ProjectDescriptionScreenState extends State<ProjectDescriptionScreen> {
  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    return ListView(
      children: [
        Column(
          children: [
            SizedBox(
              height: 500,
              width: 250,
              child: Image.network(project.photoUrl, fit: BoxFit.fill),
            ),
            Align(child: Text(project.title, style: textStyleBold)),

            Align(child: Text(project.graduation, style: textStyleLower)),

            Align(child: Text(project.time, style: textStyleLower)),

            Align(child: Text(project.description, style: textStyleLower)),
            const SizedBox(height: 20),
            Align(child: YoutubeButton(project.url)),
          ],
        ),
      ],
    );
  }
}
