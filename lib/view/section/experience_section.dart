import 'package:flutter/material.dart';
import 'package:portfolio/core/app_colors.dart';
import 'package:portfolio/core/app_strings.dart';
import 'package:portfolio/core/responsive.dart';
import 'package:portfolio/view/widget/experience_item.dart';
import 'package:portfolio/view/widget/section_title.dart';

class ExperienceSection extends StatefulWidget {
  const ExperienceSection({super.key});

  @override
  State<ExperienceSection> createState() => _ExperienceSectionState();
}

class _ExperienceSectionState extends State<ExperienceSection> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.backgroundColor,
      padding: Responsive.sectionPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row with title and toggle
          _buildHeader(context),
          const SizedBox(height: 40),

          // Experience content
          _buildExperienceContent(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: AppStrings.experienceTitle),
          const SizedBox(height: 20),
          _buildToggleButtons(context),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const SectionTitle(title: AppStrings.experienceTitle),
        _buildToggleButtons(context),
      ],
    );
  }

  Widget _buildToggleButtons(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTabButton(
            context,
            title: AppStrings.experienceTab1,
            isSelected: _selectedTab == 0,
            onTap: () => setState(() => _selectedTab = 0),
          ),
          _buildTabButton(
            context,
            title: AppStrings.experienceTab2,
            isSelected: _selectedTab == 1,
            onTap: () => setState(() => _selectedTab = 1),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(
    BuildContext context, {
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : AppColors.textColor,
          ),
        ),
      ),
    );
  }

  Widget _buildExperienceContent(BuildContext context) {
    // Show different content based on selected tab
    if (_selectedTab == 0) {
      return const Column(
        children: [
          ExperienceItem(
            title: AppStrings.exp1Title,
            company: AppStrings.exp1Company,
            description: AppStrings.exp1Description,
            isLast: true,
          ),
        ],
      );
    }

    // Tab 2 content (2022-2023) - Smiligence Pvt Ltd
    return const Column(
      children: [
        ExperienceItem(
          title: AppStrings.exp2Title,
          company: AppStrings.exp2Company,
          description: AppStrings.exp2Description,
          isLast: true,
        ),
      ],
    );
  }
}
