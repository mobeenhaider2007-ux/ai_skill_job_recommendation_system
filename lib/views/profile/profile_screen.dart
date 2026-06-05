import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../controllers/recommend_controller.dart';
import '../../core/app_colors.dart';
import '../../models/skill_model.dart';
import '../../widgets/glass_card.dart';
import '../auth/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final _skillController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final recommendController = Get.find<RecommendController>();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.bg, AppColors.secondary],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(Icons.arrow_back_ios,
                          color: Colors.white, size: 20),
                    ),
                    const Expanded(
                      child: Text(
                        'My Profile',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        authController.logout();
                        Get.offAll(() => LoginScreen());
                      },
                      icon: const Icon(Icons.logout,
                          color: AppColors.error, size: 22),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // User Info Card
                GlassCard(
                  padding: const EdgeInsets.all(20),
                  child: Obx(() => Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: AppColors.accent, width: 2),
                        ),
                        child: const CircleAvatar(
                          radius: 30,
                          backgroundColor: AppColors.cardBg,
                          child:
                              Icon(Icons.person, color: Colors.white, size: 30),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              authController.userName.value,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            if (authController.userSkills.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  authController.userSkills.first.name,
                                  style: const TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  )),
                ),
                const SizedBox(height: 25),

                // Skills Section
                const Text(
                  'My Skills',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Add or remove skills to get better job recommendations',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.5),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 15),

                // Add Skill Row
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _skillController,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'e.g. Python, SQL, React...',
                          hintStyle: TextStyle(
                              color: Colors.white.withValues(alpha: 0.3)),
                          filled: true,
                          fillColor: Colors.white.withValues(alpha: 0.06),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: Colors.white.withValues(alpha: 0.1)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                                color: Colors.white.withValues(alpha: 0.1)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                                color: AppColors.primary, width: 1.5),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          prefixIcon: const Icon(Icons.add_circle_outline,
                              color: AppColors.primary, size: 20),
                        ),
                        onSubmitted: (value) {
                          _addSkill(recommendController);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Material(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => _addSkill(recommendController),
                        child: const Padding(
                          padding: EdgeInsets.all(14),
                          child: Icon(Icons.add, color: Colors.white, size: 22),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Skill Chips
                Obx(() => Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: recommendController.userSkills.map((skill) {
                    return Chip(
                      label: Text(
                        skill.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      backgroundColor:
                          AppColors.primary.withValues(alpha: 0.25),
                      side: BorderSide(
                          color: AppColors.primary.withValues(alpha: 0.4)),
                      deleteIcon: const Icon(Icons.close,
                          size: 16, color: AppColors.error),
                      onDeleted: () {
                        recommendController.removeSkill(skill);
                        // Sync with AuthController
                        authController.updateSkills(recommendController.userSkills.toList());
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    );
                  }).toList(),
                )),

                const SizedBox(height: 30),

                // Stats
                Obx(() => GlassCard(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStat(
                        '${recommendController.userSkills.length}',
                        'Total Skills',
                        Icons.star,
                        AppColors.accent,
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                      _buildStat(
                        '${recommendController.recommendations.where((j) => j.matchPercentage > 0).length}',
                        'Matching Jobs',
                        Icons.work,
                        AppColors.success,
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                      _buildStat(
                        '${recommendController.recommendations.where((j) => j.matchPercentage == 100).length}',
                        'Perfect Match',
                        Icons.verified,
                        AppColors.primary,
                      ),
                    ],
                  ),
                )),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _addSkill(RecommendController controller) {
    final skill = _skillController.text.trim();
    if (skill.isNotEmpty) {
      // Check if already at 20 skills limit
      if (controller.userSkills.length >= 20) {
        Get.snackbar(
          'Skill Limit Reached',
          'You can have a maximum of 20 skills.',
          backgroundColor: AppColors.warning.withValues(alpha: 0.8),
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
          borderRadius: 12,
        );
        return;
      }
      
      // Add skill with intermediate level as default
      controller.addSkill(skill, SkillLevel.intermediate);
      
      // Sync with AuthController
      final authController = Get.find<AuthController>();
      authController.updateSkills(controller.userSkills.toList());
      
      _skillController.clear();
    }
  }

  Widget _buildStat(
      String value, String label, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.5),
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}
