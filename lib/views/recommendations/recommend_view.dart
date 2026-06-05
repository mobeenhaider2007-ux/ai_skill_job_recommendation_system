import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/recommend_controller.dart';
import '../../core/app_colors.dart';
import '../../models/job_models.dart';
import '../../services/google_search_service.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/shimmer_loading.dart';
import '../skills/skill_gap_screen.dart';

class RecommendView extends StatelessWidget {
  const RecommendView({super.key});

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
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(Icons.arrow_back_ios,
                          color: Colors.white, size: 20),
                    ),
                    const Expanded(
                      child: Text(
                        'AI Recommendations',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Obx(() => Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Data source badge
                        if (controller.dataSource.value.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            margin: const EdgeInsets.only(right: 8),
                            decoration: BoxDecoration(
                              color: controller.dataSource.value == 'Cache'
                                  ? AppColors.warning.withValues(alpha: 0.2)
                                  : AppColors.success.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  controller.dataSource.value == 'Cache'
                                      ? Icons.wifi_off
                                      : Icons.cloud_done,
                                  size: 12,
                                  color: controller.dataSource.value == 'Cache'
                                      ? AppColors.warning
                                      : AppColors.success,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  controller.dataSource.value,
                                  style: TextStyle(
                                    color: controller.dataSource.value == 'Cache'
                                        ? AppColors.warning
                                        : AppColors.success,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${controller.recommendations.length} jobs',
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    )),
                  ],
                ),
              ),

              // Offline banner
              Obx(() {
                if (controller.isUsingCache.value) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.warning.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: AppColors.warning.withValues(alpha: 0.3)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.wifi_off,
                            color: AppColors.warning, size: 14),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Showing cached results — Pull down to refresh',
                            style: TextStyle(
                                color: AppColors.warning, fontSize: 11),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => controller.retryFetch(),
                          child: const Icon(Icons.refresh,
                              color: AppColors.warning, size: 16),
                        ),
                      ],
                    ),
                  );
                }
                return const SizedBox.shrink();
              }),

              // Job List
              Expanded(
                child: Obx(() {
                  // Shimmer loading
                  if (controller.isApiLoading.value) {
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: 6,
                      itemBuilder: (context, index) =>
                          const JobCardShimmer(),
                    );
                  }

                  // Error state
                  if (controller.apiError.value.isNotEmpty &&
                      controller.recommendations.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.cloud_off,
                                color: Colors.white30, size: 64),
                            const SizedBox(height: 16),
                            Text(
                              controller.apiError.value,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  color: Colors.white54, fontSize: 14),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              onPressed: () => controller.retryFetch(),
                              icon: const Icon(Icons.refresh, size: 18),
                              label: const Text('Retry'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  // Empty state
                  if (controller.recommendations.isEmpty) {
                    return const Center(
                      child: Text('No recommendations yet. Add skills!',
                          style: TextStyle(color: Colors.white54)),
                    );
                  }

                  // Pull-to-refresh job list
                  return RefreshIndicator(
                    onRefresh: () => controller.retryFetch(),
                    color: AppColors.primary,
                    backgroundColor: AppColors.cardBg,
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: controller.recommendations.length,
                      itemBuilder: (context, index) {
                        final job = controller.recommendations[index];
                        return _buildJobCard(job, controller);
                      },
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildJobCard(JobModel job, RecommendController controller) {
    final isFullMatch = job.matchPercentage == 100;

    return GestureDetector(
      onTap: () {
        if (!isFullMatch) {
          Get.to(() => SkillGapScreen(job: job));
        } else {
          Get.snackbar(
            '🎉 Perfect Match!',
            'You have all skills for ${job.title} at ${job.company}!',
            backgroundColor: AppColors.success.withValues(alpha: 0.9),
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            margin: const EdgeInsets.all(16),
            borderRadius: 12,
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        child: GlassCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Company logo initial
                  Container(
                    width: 44, height: 44,
                    decoration: BoxDecoration(
                      color: _getMatchColor(job.matchPercentage)
                          .withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        job.company.isNotEmpty
                            ? job.company[0].toUpperCase()
                            : '?',
                        style: TextStyle(
                          color: _getMatchColor(job.matchPercentage),
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          job.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${job.company}  •  ${job.salary}',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.6),
                            fontSize: 12,
                          ),
                        ),
                        if (job.location.isNotEmpty)
                          Text(
                            '📍 ${job.location}',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.4),
                              fontSize: 10,
                            ),
                          ),
                      ],
                    ),
                  ),
                  // Match Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getMatchColor(job.matchPercentage)
                          .withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: _getMatchColor(job.matchPercentage)
                            .withValues(alpha: 0.4),
                      ),
                    ),
                    child: Text(
                      '${job.matchPercentage.toInt()}%',
                      style: TextStyle(
                        color: _getMatchColor(job.matchPercentage),
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),

              if (job.description.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  job.description,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.4),
                    fontSize: 12,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],

              const SizedBox(height: 12),

              // Required Skills — missing skills are tappable for Google research
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: job.requiredSkills.map((skill) {
                  final hasSkill = controller.userSkills
                      .map((s) => s.name.toLowerCase())
                      .contains(skill.toLowerCase());
                  return GestureDetector(
                    onTap: hasSkill
                        ? null
                        : () => GoogleSearchService.openSkillResearch(skill),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: hasSkill
                            ? AppColors.success.withValues(alpha: 0.15)
                            : AppColors.error.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            skill,
                            style: TextStyle(
                              color: hasSkill
                                  ? AppColors.success
                                  : AppColors.error,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (!hasSkill) ...[
                            const SizedBox(width: 4),
                            Icon(Icons.search, size: 10,
                                color: AppColors.error.withValues(alpha: 0.7)),
                          ],
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              // Company & Actions row
              const SizedBox(height: 10),
              Row(
                children: [
                  // Company name — tappable for careers
                  GestureDetector(
                    onTap: () =>
                        GoogleSearchService.openCompanyCareers(job.company),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.business, size: 12,
                            color: Colors.white.withValues(alpha: 0.4)),
                        const SizedBox(width: 4),
                        Text(
                          job.company,
                          style: TextStyle(
                            color: AppColors.accent.withValues(alpha: 0.7),
                            fontSize: 11,
                            decoration: TextDecoration.underline,
                            decorationColor:
                                AppColors.accent.withValues(alpha: 0.3),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  // Apply button
                  if (job.applyUrl.isNotEmpty)
                    GestureDetector(
                      onTap: () =>
                          GoogleSearchService.openJobPosting(job.applyUrl),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.success.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color:
                                  AppColors.success.withValues(alpha: 0.3)),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.open_in_new,
                                size: 12, color: AppColors.success),
                            SizedBox(width: 4),
                            Text(
                              'Apply',
                              style: TextStyle(
                                color: AppColors.success,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (!isFullMatch) ...[
                    const SizedBox(width: 8),
                    Text(
                      'Skill Gap →',
                      style: TextStyle(
                        color: AppColors.primary.withValues(alpha: 0.8),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getMatchColor(double percentage) {
    if (percentage >= 80) return AppColors.success;
    if (percentage >= 50) return AppColors.warning;
    return AppColors.error;
  }
}