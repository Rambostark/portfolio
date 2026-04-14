import 'package:flutter/material.dart';
import 'package:portfolio/core/app_colors.dart';
import 'package:portfolio/core/app_strings.dart';
import 'package:portfolio/core/app_text_styles.dart';
import 'package:portfolio/core/responsive.dart';
import 'package:portfolio/view/widget/section_title.dart';
import 'package:portfolio/view/widget/skill_progress_bar.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      color: AppColors.secondaryBackgroundColor,
      padding: Responsive.sectionPadding(context),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildImage(context),
                const SizedBox(height: 40),
                _buildContent(context),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 4,
                  child: _buildImage(context),
                ),
                const SizedBox(width: 60),
                Expanded(
                  flex: 5,
                  child: _buildContent(context),
                ),
              ],
            ),
    );
  }

  Widget _buildImage(BuildContext context) {
    final imageSize = Responsive.value<double>(
      context,
      mobile: 300,
      tablet: 350,
      desktop: 400,
    );

    return Center(
      child: Container(
        width: imageSize,
        height: imageSize * 1.1,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.cardBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowColor.withValues(alpha: 0.1),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              // Placeholder for profile image
              Container(
                color: AppColors.primaryLight,
                child: Center(
                  child: Icon(
                    Icons.person,
                    size: imageSize * 0.4,
                    color: AppColors.primaryColor.withValues(alpha: 0.3),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: AppStrings.aboutTitle,
        ),
        const SizedBox(height: 24),

        // Headline
        Text(
          AppStrings.aboutHeadline,
          style: AppTextStyles.heroTitle(context),
        ),
        const SizedBox(height: 32),

        // Skills progress bars
        SkillProgressBar(
          skillName: AppStrings.skill1Name,
          percentage: AppStrings.skill1Percentage,
        ),
        const SizedBox(height: 20),

        SkillProgressBar(
          skillName: AppStrings.skill2Name,
          percentage: AppStrings.skill2Percentage,
        ),
        const SizedBox(height: 20),

        SkillProgressBar(
          skillName: AppStrings.skill3Name,
          percentage: AppStrings.skill3Percentage,
        ),
        const SizedBox(height: 20),

        SkillProgressBar(
          skillName: AppStrings.skill4Name,
          percentage: AppStrings.skill4Percentage,
        ),
      ],
    );
  }
}