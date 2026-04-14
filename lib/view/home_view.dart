import 'package:flutter/material.dart';
import 'package:portfolio/core/app_view_model.dart';
import 'package:portfolio/view/section/about_section.dart';
import 'package:portfolio/view/section/experience_section.dart';
import 'package:portfolio/view/section/footer_section.dart';
import 'package:portfolio/view/section/hero_section.dart';
import 'package:portfolio/view/section/project_section.dart';
import 'package:portfolio/view/widget/nav_bar.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final GlobalKey heroKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey experienceKey = GlobalKey();
  final GlobalKey projectKey = GlobalKey();
  final GlobalKey footerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _setSectionOffsets();
    });
  }

  void _setSectionOffsets() {
    final vm = context.read<AppViewModel>();
    vm.setSection('home', _getOffset(heroKey));
    vm.setSection('about', _getOffset(aboutKey));
    vm.setSection('experience', _getOffset(experienceKey));
    vm.setSection('project', _getOffset(projectKey));
    vm.setSection('footer', _getOffset(footerKey));
  }

  double _getOffset(GlobalKey key) {
    final renderBox = key.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return 0;
    return renderBox.localToGlobal(Offset.zero).dy;
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AppViewModel>();

    return Scaffold(
      body: Column(
        children: [
          // Fixed NavBar at top
          const NavBar(),

          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              controller: vm.scrollController,
              child: Column(
                children: [
                  HeroSection(key: heroKey),
                  AboutSection(key: aboutKey),
                  ExperienceSection(key: experienceKey),
                  ProjectSection(key: projectKey),
                  FooterSection(key: footerKey),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}