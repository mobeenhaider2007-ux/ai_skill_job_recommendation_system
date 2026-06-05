import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../controllers/recommend_controller.dart';
import '../../core/app_colors.dart';
import '../../models/salary_estimate.dart';
import '../../widgets/glass_card.dart';

class CareerAnalyticsScreen extends StatelessWidget {
  const CareerAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RecommendController>();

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                    ),
                    const Expanded(
                      child: Text(
                        'Career Analytics',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.analytics, color: AppColors.primary, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            'Insights',
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Obx(() {
                    final skillDomains = _categorizeSkills(controller.userSkills.map((s) => s.name).toList());

                    // Calculate salary estimate
                    final salaryEstimate = SalaryEstimate.calculateFromSkills(controller.userSkills.toList());

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Salary Estimator Card
                        _buildSalaryEstimator(salaryEstimate),

                        const SizedBox(height: 20),

                        // Skill Distribution Card
                        GlassCard(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Icon(Icons.pie_chart, color: AppColors.primary, size: 24),
                                  ),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Skill Distribution',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          'Your skills across domains',
                                          style: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 30),

                              // Pie Chart
                              if (skillDomains.isNotEmpty)
                                SizedBox(
                                  height: 250,
                                  child: PieChart(
                                    PieChartData(
                                      sections: _buildPieChartSections(skillDomains),
                                      sectionsSpace: 2,
                                      centerSpaceRadius: 60,
                                      borderData: FlBorderData(show: false),
                                    ),
                                  ),
                                )
                              else
                                Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(40),
                                    child: Text(
                                      'Add skills to see analytics',
                                      style: TextStyle(
                                        color: Colors.white.withValues(alpha: 0.5),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Legend
                        if (skillDomains.isNotEmpty)
                          GlassCard(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Domain Breakdown',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ...skillDomains.entries.map((entry) {
                                  final percentage = (entry.value.length / controller.userSkills.length * 100).toStringAsFixed(1);
                                  return _buildLegendItem(
                                    entry.key,
                                    entry.value.length,
                                    percentage,
                                    _getDomainColor(entry.key),
                                    entry.value,
                                  );
                                }),
                              ],
                            ),
                          ),

                        const SizedBox(height: 20),

                        // Stats Grid
                        Row(
                          children: [
                            Expanded(
                              child: _buildStatCard(
                                'Total Skills',
                                '${controller.userSkills.length}',
                                Icons.star,
                                AppColors.accent,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildStatCard(
                                'Domains',
                                '${skillDomains.length}',
                                Icons.category,
                                AppColors.primary,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child: _buildStatCard(
                                'Job Matches',
                                '${controller.recommendations.where((j) => j.matchPercentage > 0).length}',
                                Icons.work,
                                AppColors.success,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildStatCard(
                                'Perfect Fits',
                                '${controller.recommendations.where((j) => j.matchPercentage == 100).length}',
                                Icons.verified,
                                AppColors.warning,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSalaryEstimator(SalaryEstimate estimate) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.attach_money, color: AppColors.success, size: 24),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Salary Estimator',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Based on your skills & market trends',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  estimate.experienceLevel,
                  style: const TextStyle(
                    color: AppColors.accent,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Average Salary
          Center(
            child: Column(
              children: [
                Text(
                  'Estimated Annual Salary',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  estimate.formattedAverage,
                  style: const TextStyle(
                    color: AppColors.success,
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Range: ${estimate.formattedRange}',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Salary Range Bar
          Container(
            height: 8,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              gradient: LinearGradient(
                colors: [
                  AppColors.warning,
                  AppColors.success,
                  AppColors.accent,
                ],
              ),
            ),
          ),

          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                estimate.formattedRange.split(' - ')[0],
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 11,
                ),
              ),
              Text(
                estimate.formattedRange.split(' - ')[1],
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 11,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Top Paying Skills
          if (estimate.topPayingSkills.isNotEmpty) ...[
            Text(
              'Your Top Earning Skills',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            ...estimate.topPayingSkills.asMap().entries.map((entry) {
              final index = entry.key;
              final skill = entry.value;
              final contribution = estimate.skillContributions[skill] ?? 0;
              final icons = ['🥇', '🥈', '🥉'];
              
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.success.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      icons[index],
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        skill,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      '+\$${(contribution / 1000).toStringAsFixed(0)}k',
                      style: const TextStyle(
                        color: AppColors.success,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],

          const SizedBox(height: 16),

          // Info Box
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: AppColors.primary, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Salary updates automatically when you add or update skills!',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Map<String, List<String>> _categorizeSkills(List<String> skills) {
    final Map<String, List<String>> domains = {};

    final domainMapping = {
      'Mobile Development': ['flutter', 'dart', 'react native', 'swift', 'kotlin', 'android', 'ios'],
      'Web Development': ['react', 'angular', 'vue', 'html', 'css', 'javascript', 'typescript', 'node.js', 'django', 'flask'],
      'Backend': ['python', 'java', 'node.js', 'php', 'ruby', 'go', 'rust', 'sql', 'mongodb', 'postgresql'],
      'Cloud & DevOps': ['aws', 'azure', 'gcp', 'docker', 'kubernetes', 'ci/cd', 'jenkins', 'terraform'],
      'Data & AI': ['machine learning', 'tensorflow', 'pytorch', 'data science', 'pandas', 'numpy', 'ai'],
      'Tools & Others': ['git', 'firebase', 'api integration', 'ui design', 'figma', 'postman'],
    };

    for (var skill in skills) {
      bool categorized = false;
      for (var entry in domainMapping.entries) {
        if (entry.value.any((keyword) => skill.toLowerCase().contains(keyword))) {
          domains.putIfAbsent(entry.key, () => []);
          domains[entry.key]!.add(skill);
          categorized = true;
          break;
        }
      }
      if (!categorized) {
        domains.putIfAbsent('Tools & Others', () => []);
        domains['Tools & Others']!.add(skill);
      }
    }

    return domains;
  }

  List<PieChartSectionData> _buildPieChartSections(Map<String, List<String>> skillDomains) {
    final total = skillDomains.values.fold<int>(0, (sum, list) => sum + list.length);
    
    return skillDomains.entries.map((entry) {
      final percentage = (entry.value.length / total * 100);
      final color = _getDomainColor(entry.key);

      return PieChartSectionData(
        value: entry.value.length.toDouble(),
        title: '${percentage.toStringAsFixed(0)}%',
        color: color,
        radius: 80,
        titleStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }

  Color _getDomainColor(String domain) {
    switch (domain) {
      case 'Mobile Development':
        return const Color(0xFF6C63FF);
      case 'Web Development':
        return const Color(0xFF22C55E);
      case 'Backend':
        return const Color(0xFFFBBF24);
      case 'Cloud & DevOps':
        return const Color(0xFFEF4444);
      case 'Data & AI':
        return const Color(0xFF8B5CF6);
      case 'Tools & Others':
        return const Color(0xFF06B6D4);
      default:
        return AppColors.primary;
    }
  }

  Widget _buildLegendItem(String domain, int count, String percentage, Color color, List<String> skills) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  domain,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                '$count skills',
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '$percentage%',
                  style: TextStyle(
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: skills.map((skill) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                skill,
                style: TextStyle(
                  color: color,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.6),
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
