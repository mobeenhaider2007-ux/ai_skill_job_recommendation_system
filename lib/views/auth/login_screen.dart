import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../controllers/recommend_controller.dart';
import '../../core/app_colors.dart';
import '../../models/skill_model.dart';
import '../../widgets/glass_card.dart';
import '../splash/splash_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final _nameController = TextEditingController();
  final _expertiseController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
            colors: [
              AppColors.bg,
              AppColors.secondary,
              AppColors.bg,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // App Icon
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primary.withValues(alpha: 0.6),
                          AppColors.primary.withValues(alpha: 0.2),
                        ],
                      ),
                    ),
                    child: const Icon(
                      Icons.auto_awesome,
                      size: 60,
                      color: AppColors.accent,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'AI SKILL & JOB',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your AI-Powered Career Companion',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Login Card
                  GlassCard(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Welcome!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Enter your details to get started',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.6),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 24),

                        // Name Field
                        _buildLabel('Your Name'),
                        const SizedBox(height: 8),
                        _buildTextField(
                          controller: _nameController,
                          hint: 'e.g. Mubeen Haider',
                          icon: Icons.person_outline,
                        ),
                        const SizedBox(height: 20),

                        // Skills Field (Multi-Skill Input)
                        _buildLabel('Your Skills (comma-separated)'),
                        const SizedBox(height: 8),
                        _buildTextField(
                          controller: _expertiseController,
                          hint: 'e.g. Flutter, React Native, API, Firebase',
                          icon: Icons.work_outline,
                          maxLines: 3,
                        ),
                        const SizedBox(height: 20),

                        // CV Upload Button
                        Obx(() => SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: OutlinedButton.icon(
                            onPressed: recommendController.isCVParsing.value
                                ? null
                                : () => _handleCVUpload(recommendController),
                            icon: recommendController.isCVParsing.value
                                ? SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        AppColors.primary.withValues(alpha: 0.5),
                                      ),
                                    ),
                                  )
                                : const Icon(Icons.upload_file, size: 20),
                            label: Text(
                              recommendController.isCVParsing.value
                                  ? 'Parsing CV...'
                                  : 'Upload CV (Auto-Fill)',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.primary,
                              side: BorderSide(
                                color: AppColors.primary.withValues(alpha: 0.5),
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        )),
                        const SizedBox(height: 30),

                        // Login Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: _handleLogin,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Get Started',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.white.withValues(alpha: 0.8),
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.3)),
        prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.06),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.white.withValues(alpha: 0.1),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.white.withValues(alpha: 0.1),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 1.5,
          ),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  Future<void> _handleCVUpload(RecommendController controller) async {
    await controller.parseCV();
    
    // Auto-fill the skills field with parsed skills
    final skillNames = controller.userSkills.map((s) => s.name).join(', ');
    _expertiseController.text = skillNames;
    
    Get.snackbar(
      '✅ CV Parsed Successfully!',
      '${controller.userSkills.length} skills extracted from your resume',
      backgroundColor: AppColors.success.withValues(alpha: 0.9),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
    );
  }

  void _handleLogin() {
    final name = _nameController.text.trim();
    final skillsInput = _expertiseController.text.trim();

    if (name.isEmpty || skillsInput.isEmpty) {
      Get.snackbar(
        'Missing Info',
        'Please enter both your name and skills.',
        backgroundColor: AppColors.error.withValues(alpha: 0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    // Parse comma-separated skills and trim each one
    final skillsList = skillsInput
        .split(',')
        .map((skill) => skill.trim())
        .where((skill) => skill.isNotEmpty)
        .toList();

    if (skillsList.isEmpty) {
      Get.snackbar(
        'Invalid Skills',
        'Please enter at least one valid skill.',
        backgroundColor: AppColors.error.withValues(alpha: 0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    // Limit to 20 skills for reasonable professional range
    if (skillsList.length > 20) {
      Get.snackbar(
        'Too Many Skills',
        'Please limit to 20 skills maximum.',
        backgroundColor: AppColors.warning.withValues(alpha: 0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    final authController = Get.find<AuthController>();
    final recommendController = Get.find<RecommendController>();
    
    // Convert to SkillModel with intermediate level as default
    final skillModels = skillsList
        .map((name) => SkillModel(name: name, level: SkillLevel.intermediate))
        .toList();
    
    // Save user info and skills
    authController.login(name, skillModels);
    recommendController.initializeSkills(skillModels);
    
    Get.off(() => const SplashScreen());
  }
}
