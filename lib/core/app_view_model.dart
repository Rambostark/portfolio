import 'package:flutter/material.dart';
import 'package:portfolio/core/app_enum.dart';

class AppViewModel extends ChangeNotifier {
  final Map<String, double> sectionOffsets = {};
  final ScrollController scrollController = ScrollController();

  AppSection _currentSection = AppSection.home;

  AppSection get currentSection => _currentSection;

  void setSection(String section, double offset) {
    sectionOffsets[section] = offset;
  }

  void scrollToSection(AppSection section) {
    final sectionName = _getSectionName(section);
    final offset = sectionOffsets[sectionName];

    if (offset != null) {
      // Adjust offset to account for navbar height
      final adjustedOffset = offset > 0 ? offset - 60 : 0.0;

      scrollController.animateTo(
        adjustedOffset,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
      _currentSection = section;
      notifyListeners();
    }
  }

  String _getSectionName(AppSection section) {
    switch (section) {
      case AppSection.home:
        return 'home';
      case AppSection.about:
        return 'about';
      case AppSection.experience:
        return 'experience';
      case AppSection.project:
        return 'project';
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
}