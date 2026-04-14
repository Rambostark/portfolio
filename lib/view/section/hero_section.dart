import 'package:flutter/material.dart';
import 'package:portfolio/core/app_colors.dart';
import 'package:portfolio/core/app_strings.dart';
import 'package:portfolio/core/app_text_styles.dart';
import 'package:portfolio/core/responsive.dart';
import 'package:portfolio/view/widget/primary_button.dart';
import 'package:portfolio/view/widget/outlined_button.dart';
import 'package:portfolio/view/widget/service_card.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildMainHero(context),
        _buildSecondaryHero(context),
        _buildServicesSection(context),
      ],
    );
  }

  Widget _buildMainHero(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: AppColors.heroGradient,
        ),
      ),
      child: Padding(
        padding: Responsive.sectionPadding(context),
        child: isMobile
            ? Column(
                children: [
                  _buildHeroContent(context),
                  const SizedBox(height: 40),
                  _buildHeroImage(context),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 5,
                    child: _buildHeroContent(context),
                  ),
                  const SizedBox(width: 40),
                  Expanded(
                    flex: 4,
                    child: _buildHeroImage(context),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildHeroContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Tagline
        Text(
          AppStrings.heroTagline,
          style: AppTextStyles.heroTagline(context),
        ),
        const SizedBox(height: 16),

        // Title
        Text(
          AppStrings.heroTitle,
          style: AppTextStyles.heroTitle(context),
        ),

        // Name
        Text(
          AppStrings.heroName,
          style: AppTextStyles.heroName(context),
        ),
        const SizedBox(height: 20),

        // Description
        Text(
          AppStrings.heroDescription,
          style: AppTextStyles.heroDescription(context),
        ),
        const SizedBox(height: 32),

        // Buttons
        Wrap(
          spacing: 16,
          runSpacing: 12,
          children: [
            PrimaryButton(
              text: AppStrings.heroAboutMeButton,
              onPressed: () {},
            ),
            OutlinedAppButton(
              text: AppStrings.heroSeeMyWorkButton,
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeroImage(BuildContext context) {
    final imageSize = Responsive.value<double>(
      context,
      mobile: 280,
      tablet: 320,
      desktop: 400,
    );

    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background shape
          Container(
            width: imageSize,
            height: imageSize,
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(imageSize * 0.4),
                topRight: Radius.circular(imageSize * 0.4),
                bottomLeft: Radius.circular(imageSize * 0.1),
                bottomRight: Radius.circular(imageSize * 0.1),
              ),
            ),
          ),
          // Profile image placeholder
          Container(
            width: imageSize * 0.85,
            height: imageSize * 0.95,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(imageSize * 0.35),
                topRight: Radius.circular(imageSize * 0.35),
                bottomLeft: Radius.circular(imageSize * 0.05),
                bottomRight: Radius.circular(imageSize * 0.05),
              ),
              color: AppColors.primaryLight,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(imageSize * 0.35),
                topRight: Radius.circular(imageSize * 0.35),
                bottomLeft: Radius.circular(imageSize * 0.05),
                bottomRight: Radius.circular(imageSize * 0.05),
              ),
              child: Icon(
                Icons.person,
                size: imageSize * 0.5,
                color: AppColors.primaryColor.withValues(alpha: 0.3),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecondaryHero(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      color: AppColors.backgroundColor,
      padding: Responsive.sectionPadding(context),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSecondaryTitle(context),
                const SizedBox(height: 32),
                _buildSecondaryContent(context),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 4,
                  child: _buildSecondaryTitle(context),
                ),
                const SizedBox(width: 60),
                Expanded(
                  flex: 5,
                  child: _buildSecondaryContent(context),
                ),
              ],
            ),
    );
  }

  Widget _buildSecondaryTitle(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.heroSecondaryIntro,
          style: AppTextStyles.heroTagline(context),
        ),
        const SizedBox(height: 16),
        Text(
          AppStrings.heroSecondaryTitle,
          style: AppTextStyles.heroTitle(context),
        ),
      ],
    );
  }

  Widget _buildSecondaryContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.heroSecondaryDescription,
          style: AppTextStyles.heroDescription(context),
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 16,
          runSpacing: 12,
          children: [
            PrimaryButton(
              text: AppStrings.downloadCvButton,
              icon: Icons.download,
              onPressed: () {},
            ),
            OutlinedAppButton(
              text: AppStrings.myExpertAreas,
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildServicesSection(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      color: AppColors.backgroundColor,
      padding: Responsive.sectionPadding(context),
      child: isMobile
          ? Column(
              children: [
                ServiceCard(
                  icon: Icons.flutter_dash,
                  title: AppStrings.service1Title,
                  description: AppStrings.service1Description,
                  skills: AppStrings.service1Skills,
                ),
                const SizedBox(height: 20),
                ServiceCard(
                  icon: Icons.architecture,
                  title: AppStrings.service2Title,
                  description: AppStrings.service2Description,
                  skills: AppStrings.service2Skills,
                ),
                const SizedBox(height: 20),
                ServiceCard(
                  icon: Icons.group,
                  title: AppStrings.service3Title,
                  description: AppStrings.service3Description,
                  skills: AppStrings.service3Skills,
                ),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ServiceCard(
                    icon: Icons.flutter_dash,
                    title: AppStrings.service1Title,
                    description: AppStrings.service1Description,
                    skills: AppStrings.service1Skills,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: ServiceCard(
                    icon: Icons.architecture,
                    title: AppStrings.service2Title,
                    description: AppStrings.service2Description,
                    skills: AppStrings.service2Skills,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: ServiceCard(
                    icon: Icons.group,
                    title: AppStrings.service3Title,
                    description: AppStrings.service3Description,
                    skills: AppStrings.service3Skills,
                  ),
                ),
              ],
            ),
    );
  }
}