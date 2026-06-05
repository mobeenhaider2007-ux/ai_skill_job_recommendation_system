import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/auth_controller.dart';
import '../../controllers/recommend_controller.dart';
import '../../core/app_colors.dart';
import '../../models/skill_model.dart';
import '../../widgets/glass_card.dart';
import '../splash/splash_screen.dart';

class EnhancedLoginScreen extends StatefulWidget {
  const EnhancedLoginScreen({super.key});

  @override
  State<EnhancedLoginScreen> createState() => _EnhancedLoginScreenState();
}

class _EnhancedLoginScreenState extends State<EnhancedLoginScreen> {
  final _nameController = TextEditingController();
  final _customSkillsController = TextEditingController();
  final _linkedInController = TextEditingController();
  
  // Predefined skills list (60+ popular skills)
  final List<String> predefinedSkills = [
    'Flutter',
    'Dart',
    'React Native',
    'React',
    'Angular',
    'Vue.js',
    'JavaScript',
    'TypeScript',
    'Python',
    'Java',
    'Kotlin',
    'Swift',
    'C++',
    'C#',
    'Go',
    'Rust',
    'PHP',
    'Ruby',
    'Node.js',
    'Django',
    'Flask',
    'Spring Boot',
    'HTML',
    'CSS',
    'Tailwind CSS',
    'Bootstrap',
    'SQL',
    'MySQL',
    'PostgreSQL',
    'MongoDB',
    'Redis',
    'Firebase',
    'AWS',
    'Azure',
    'GCP',
    'Docker',
    'Kubernetes',
    'CI/CD',
    'Jenkins',
    'Git',
    'GitHub',
    'GitLab',
    'API Integration',
    'REST API',
    'GraphQL',
    'Machine Learning',
    'TensorFlow',
    'PyTorch',
    'Data Science',
    'AI',
    'Deep Learning',
    'NLP',
    'UI Design',
    'UX Design',
    'Figma',
    'Adobe XD',
    'Photoshop',
    'Illustrator',
    'Postman',
    'Jira',
    'Agile',
    'Scrum',
  ];
  
  final List<String> selectedSkills = [];
  bool showCustomInput = false;
  String? selectedDropdownSkill;
  String selectedLocation = 'Remote'; // Default location preference

  @override
  void dispose() {
    _nameController.dispose();
    _customSkillsController.dispose();
    _linkedInController.dispose();
    super.dispose();
  }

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

                        // Location Preference
                        _buildLabel('Job Location Preference'),
                        const SizedBox(height: 8),
                        _buildLocationDropdown(),
                        const SizedBox(height: 20),

                        // Skills Dropdown
                        _buildLabel('Select Your Skills'),
                        const SizedBox(height: 8),
                        _buildSkillsDropdown(),
                        const SizedBox(height: 12),

                        // Selected Skills Display
                        if (selectedSkills.isNotEmpty)
                          _buildSelectedSkillsChips(),
                        
                        if (selectedSkills.isNotEmpty)
                          const SizedBox(height: 12),

                        // Custom Skills Toggle
                        Row(
                          children: [
                            Checkbox(
                              value: showCustomInput,
                              onChanged: (value) {
                                setState(() {
                                  showCustomInput = value ?? false;
                                });
                              },
                              activeColor: AppColors.accent,
                              checkColor: Colors.white,
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    showCustomInput = !showCustomInput;
                                  });
                                },
                                child: Text(
                                  'Add custom skills (comma-separated)',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.8),
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        // Custom Skills Input
                        if (showCustomInput) ...[
                          const SizedBox(height: 12),
                          _buildTextField(
                            controller: _customSkillsController,
                            hint: 'e.g. Blockchain, Web3, Solidity',
                            icon: Icons.add_circle_outline,
                            maxLines: 2,
                          ),
                        ],

                        const SizedBox(height: 20),

                        // LinkedIn Profile Import
                        _buildLinkedInImport(recommendController),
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

  Widget _buildSkillsDropdown() {
    // Filter out already selected skills
    final availableSkills = predefinedSkills
        .where((skill) => !selectedSkills.contains(skill))
        .toList();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedDropdownSkill,
          hint: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.work_outline, color: AppColors.primary, size: 20),
                const SizedBox(width: 12),
                Text(
                  'Choose from ${availableSkills.length} skills...',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.3),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          isExpanded: true,
          dropdownColor: AppColors.cardBg,
          icon: Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Icon(
              Icons.arrow_drop_down,
              color: Colors.white.withValues(alpha: 0.6),
            ),
          ),
          items: availableSkills.map((String skill) {
            return DropdownMenuItem<String>(
              value: skill,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  skill,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null && !selectedSkills.contains(newValue)) {
              setState(() {
                selectedSkills.add(newValue);
                selectedDropdownSkill = null; // Reset dropdown
              });
            }
          },
        ),
      ),
    );
  }

  Widget _buildSelectedSkillsChips() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle, color: AppColors.success, size: 16),
              const SizedBox(width: 6),
              Text(
                'Selected Skills (${selectedSkills.length})',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: selectedSkills.map((skill) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: 0.8),
                      AppColors.accent.withValues(alpha: 0.6),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      skill,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSkills.remove(skill);
                        });
                      },
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkedInImport(RecommendController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFF0077B5),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(
                Icons.work,
                color: Colors.white,
                size: 16,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Import from LinkedIn',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _linkedInController,
          style: const TextStyle(color: Colors.white, fontSize: 13),
          decoration: InputDecoration(
            hintText: 'https://linkedin.com/in/your-profile',
            hintStyle: TextStyle(
              color: Colors.white.withValues(alpha: 0.3),
              fontSize: 13,
            ),
            prefixIcon: const Icon(
              Icons.link,
              color: Color(0xFF0077B5),
              size: 20,
            ),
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
                color: Color(0xFF0077B5),
                width: 1.5,
              ),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton.icon(
            onPressed: controller.isCVParsing.value
                ? null
                : () => _handleLinkedInImport(controller),
            icon: controller.isCVParsing.value
                ? SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  )
                : const Icon(Icons.download, size: 18),
            label: Text(
              controller.isCVParsing.value
                  ? 'Importing Skills...'
                  : 'Import Skills from LinkedIn',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0077B5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _handleLinkedInImport(RecommendController controller) async {
    final linkedInUrl = _linkedInController.text.trim();
    
    // Validate LinkedIn URL
    if (linkedInUrl.isEmpty) {
      Get.snackbar(
        'Missing LinkedIn URL',
        'Please enter your LinkedIn profile URL',
        backgroundColor: AppColors.error.withValues(alpha: 0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        icon: const Icon(Icons.error_outline, color: Colors.white),
      );
      return;
    }
    
    if (!linkedInUrl.toLowerCase().contains('linkedin.com')) {
      Get.snackbar(
        'Invalid LinkedIn URL',
        'Please enter a valid LinkedIn profile URL',
        backgroundColor: AppColors.error.withValues(alpha: 0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        icon: const Icon(Icons.error_outline, color: Colors.white),
      );
      return;
    }
    
    // Simulate LinkedIn profile parsing
    await controller.parseCV();
    
    // Auto-fill with parsed skills
    setState(() {
      for (var skill in controller.userSkills) {
        if (!selectedSkills.contains(skill.name)) {
          selectedSkills.add(skill.name);
        }
      }
    });
    
    Get.snackbar(
      '✅ LinkedIn Profile Imported!',
      '${controller.userSkills.length} skills extracted from your profile',
      backgroundColor: const Color(0xFF0077B5),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
      icon: const Icon(Icons.check_circle, color: Colors.white),
    );
  }

  void _handleLogin() {
    final name = _nameController.text.trim();
    
    // Combine selected skills from dropdown and custom input
    final allSkills = <String>[...selectedSkills];
    
    // Add custom skills if provided
    if (showCustomInput && _customSkillsController.text.trim().isNotEmpty) {
      final customSkills = _customSkillsController.text
          .split(',')
          .map((skill) => skill.trim())
          .where((skill) => skill.isNotEmpty && !allSkills.contains(skill))
          .toList();
      allSkills.addAll(customSkills);
    }

    // Validation
    if (name.isEmpty) {
      Get.snackbar(
        'Missing Name',
        'Please enter your name.',
        backgroundColor: AppColors.error.withValues(alpha: 0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    if (allSkills.isEmpty) {
      Get.snackbar(
        'Missing Skills',
        'Please select at least one skill from dropdown or add custom skills.',
        backgroundColor: AppColors.error.withValues(alpha: 0.8),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
      );
      return;
    }

    // Limit to 20 skills
    if (allSkills.length > 20) {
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
    final skillModels = allSkills
        .map((name) => SkillModel(name: name, level: SkillLevel.intermediate))
        .toList();
    
    // Save user info, skills, and location preference
    authController.login(name, skillModels, location: selectedLocation);
    recommendController.initializeSkills(skillModels);
    recommendController.setLocationPreference(selectedLocation);
    
    Get.off(() => const SplashScreen());
  }

  Widget _buildLocationDropdown() {
    final locations = [
      'Remote',
      'Pakistan',
      'United States',
      'United Kingdom',
      'Canada',
      'Australia',
      'Germany',
      'India',
      'UAE',
      'Singapore',
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedLocation,
          isExpanded: true,
          dropdownColor: AppColors.cardBg,
          icon: Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Icon(
              Icons.arrow_drop_down,
              color: Colors.white.withValues(alpha: 0.6),
            ),
          ),
          items: locations.map((String location) {
            IconData icon;
            Color iconColor;
            
            // Assign icons based on location
            if (location == 'Remote') {
              icon = Icons.public;
              iconColor = AppColors.accent;
            } else {
              icon = Icons.location_on;
              iconColor = AppColors.primary;
            }

            return DropdownMenuItem<String>(
              value: location,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Icon(icon, color: iconColor, size: 20),
                    const SizedBox(width: 12),
                    Text(
                      location,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              setState(() {
                selectedLocation = newValue;
              });
            }
          },
        ),
      ),
    );
  }
}
