import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:ai_skill_job_recommendation_system/controllers/auth_controller.dart';
import 'package:ai_skill_job_recommendation_system/controllers/recommend_controller.dart';
import 'package:ai_skill_job_recommendation_system/views/auth/enhanced_login_screen.dart';
import 'package:ai_skill_job_recommendation_system/views/dashboard/dashboard_screen.dart';
import 'package:ai_skill_job_recommendation_system/views/settings/settings_screen.dart';

Future<void> main() async {
  // Initialize local storage
  await GetStorage.init();

  // Register global controllers
  Get.put(AuthController());
  Get.put(RecommendController());

  final authController = Get.find<AuthController>();

  runApp(AISkillJobApp(isLoggedIn: authController.isLoggedIn.value));
}

class AISkillJobApp extends StatelessWidget {
  final bool isLoggedIn;

  const AISkillJobApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Skill Job System',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      // If already logged in (data persisted), go straight to Dashboard
      home: isLoggedIn ? const DashboardScreen() : const EnhancedLoginScreen(),
      // Named routes
      getPages: [
        GetPage(name: '/login', page: () => const EnhancedLoginScreen()),
        GetPage(name: '/dashboard', page: () => const DashboardScreen()),
        GetPage(name: '/settings', page: () => const SettingsScreen()),
      ],
    );
  }
}