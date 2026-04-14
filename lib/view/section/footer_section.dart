import 'package:flutter/material.dart';
import 'package:portfolio/core/app_colors.dart';
import 'package:portfolio/core/app_strings.dart';
import 'package:portfolio/core/app_text_styles.dart';
import 'package:portfolio/core/responsive.dart';
import 'package:portfolio/view/widget/primary_button.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      color: AppColors.footerBackgroundColor,
      padding: Responsive.sectionPadding(context),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAboutColumn(context),
                const SizedBox(height: 32),
                _buildQuickLinksColumn(context),
                const SizedBox(height: 32),
                _buildContactColumn(context),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 3,
                  child: _buildAboutColumn(context),
                ),
                const SizedBox(width: 40),
                Expanded(
                  flex: 2,
                  child: _buildQuickLinksColumn(context),
                ),
                const SizedBox(width: 40),
                Expanded(
                  flex: 3,
                  child: _buildContactColumn(context),
                ),
              ],
            ),
    );
  }

  Widget _buildAboutColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.footerAboutTitle,
          style: AppTextStyles.footerTitle(context),
        ),
        const SizedBox(height: 16),
        Text(
          AppStrings.footerAboutDescription,
          style: AppTextStyles.footerText(context),
        ),
      ],
    );
  }

  Widget _buildQuickLinksColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.footerQuickLinksTitle,
          style: AppTextStyles.footerTitle(context),
        ),
        const SizedBox(height: 16),
        _buildFooterLink(context, AppStrings.navHome),
        _buildFooterLink(context, AppStrings.navAbout),
        _buildFooterLink(context, AppStrings.navExperience),
        _buildFooterLink(context, AppStrings.navProject),
      ],
    );
  }

  Widget _buildFooterLink(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () {},
          child: Text(
            title,
            style: AppTextStyles.footerLink(context),
          ),
        ),
      ),
    );
  }

  Widget _buildContactColumn(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.footerContactTitle,
          style: AppTextStyles.footerTitle(context),
        ),
        const SizedBox(height: 16),

        // Email
        _buildContactItem(context, Icons.email_outlined, AppStrings.footerEmail),
        const SizedBox(height: 12),

        // Location
        _buildContactItem(context, Icons.location_on_outlined, AppStrings.footerLocation),
        const SizedBox(height: 12),

        // Phone
        _buildContactItem(context, Icons.phone_outlined, AppStrings.footerPhone),
        const SizedBox(height: 24),

        // Hire Me button
        PrimaryButton(
          text: AppStrings.hireMeButton,
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildContactItem(BuildContext context, IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: AppColors.primaryColor,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.footerText(context),
          ),
        ),
      ],
    );
  }
}
