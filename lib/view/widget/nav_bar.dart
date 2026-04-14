import 'package:flutter/material.dart';
import 'package:portfolio/core/app_colors.dart';
import 'package:portfolio/core/app_enum.dart';
import 'package:portfolio/core/app_strings.dart';
import 'package:portfolio/core/app_text_styles.dart';
import 'package:portfolio/core/app_view_model.dart';
import 'package:portfolio/core/responsive.dart';
import 'package:provider/provider.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AppViewModel>();
    final isMobile = Responsive.isMobile(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.value<double>(
          context,
          mobile: 20,
          desktop: 80,
        ),
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowColor.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Text(
            AppStrings.logoText,
            style: AppTextStyles.logoText(context),
          ),

          // Navigation items or hamburger menu
          if (isMobile)
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => _showMobileMenu(context, vm),
              color: AppColors.textColor,
            )
          else
            Row(
              children: [
                _NavItem(
                  title: AppStrings.navHome,
                  section: AppSection.home,
                  isActive: vm.currentSection == AppSection.home,
                  onTap: () => vm.scrollToSection(AppSection.home),
                ),
                _NavItem(
                  title: AppStrings.navAbout,
                  section: AppSection.about,
                  isActive: vm.currentSection == AppSection.about,
                  onTap: () => vm.scrollToSection(AppSection.about),
                ),
                _NavItem(
                  title: AppStrings.navExperience,
                  section: AppSection.experience,
                  isActive: vm.currentSection == AppSection.experience,
                  onTap: () => vm.scrollToSection(AppSection.experience),
                ),
                _NavItem(
                  title: AppStrings.navProject,
                  section: AppSection.project,
                  isActive: vm.currentSection == AppSection.project,
                  onTap: () => vm.scrollToSection(AppSection.project),
                ),
              ],
            ),
        ],
      ),
    );
  }

  void _showMobileMenu(BuildContext context, AppViewModel vm) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.backgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.borderColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            _MobileNavItem(
              title: AppStrings.navHome,
              onTap: () {
                Navigator.pop(context);
                vm.scrollToSection(AppSection.home);
              },
            ),
            _MobileNavItem(
              title: AppStrings.navAbout,
              onTap: () {
                Navigator.pop(context);
                vm.scrollToSection(AppSection.about);
              },
            ),
            _MobileNavItem(
              title: AppStrings.navExperience,
              onTap: () {
                Navigator.pop(context);
                vm.scrollToSection(AppSection.experience);
              },
            ),
            _MobileNavItem(
              title: AppStrings.navProject,
              onTap: () {
                Navigator.pop(context);
                vm.scrollToSection(AppSection.project);
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatefulWidget {
  final String title;
  final AppSection section;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.title,
    required this.section,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.title,
                style: AppTextStyles.navItem(
                  context,
                  isActive: widget.isActive || _isHovered,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: widget.isActive ? 20 : 0,
                height: 2,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileNavItem extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _MobileNavItem({
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: AppTextStyles.navItem(context),
        textAlign: TextAlign.center,
      ),
      onTap: onTap,
    );
  }
}
