import 'package:flutter/material.dart';
import 'package:portfolio/core/app_colors.dart';
import 'package:portfolio/core/app_strings.dart';
import 'package:portfolio/core/responsive.dart';
import 'package:portfolio/view/widget/project_card.dart';
import 'package:portfolio/view/widget/section_title.dart';

class ProjectSection extends StatelessWidget {
  const ProjectSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.secondaryBackgroundColor,
      padding: Responsive.sectionPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: AppStrings.projectsTitle),
          const SizedBox(height: 40),
          _buildProjectsGrid(context),
        ],
      ),
    );
  }

  Widget _buildProjectsGrid(BuildContext context) {
    final columns = Responsive.gridColumns(context);
    final projects = _getProjects();

    if (columns == 1) {
      // Mobile: single column
      return Column(
        children: projects
            .map((project) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: ProjectCard(
                    letter: project['letter']!,
                    title: project['title']!,
                    description: project['description']!,
                  ),
                ))
            .toList(),
      );
    }

    // Tablet/Desktop: grid layout
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: 2.5,
      ),
      itemCount: projects.length,
      itemBuilder: (context, index) {
        final project = projects[index];
        return ProjectCard(
          letter: project['letter']!,
          title: project['title']!,
          description: project['description']!,
        );
      },
    );
  }

  List<Map<String, String>> _getProjects() {
    return [
      {
        'letter': AppStrings.project1Letter,
        'title': AppStrings.project1Title,
        'description': AppStrings.project1Description,
      },
      {
        'letter': AppStrings.project2Letter,
        'title': AppStrings.project2Title,
        'description': AppStrings.project2Description,
      },
      {
        'letter': AppStrings.project3Letter,
        'title': AppStrings.project3Title,
        'description': AppStrings.project3Description,
      },
    ];
  }
}