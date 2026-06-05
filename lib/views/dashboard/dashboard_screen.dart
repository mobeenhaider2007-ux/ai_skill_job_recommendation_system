import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import '../../controllers/auth_controller.dart';
import '../../controllers/recommend_controller.dart';
import '../../core/app_colors.dart';
import '../../models/job_models.dart';
import '../../models/daily_skill_byte.dart';
import '../../services/ai_engine.dart';
import '../../services/google_search_service.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/shimmer_loading.dart';
import '../profile/profile_screen.dart';
import '../recommendations/recommend_view.dart';
import '../skills/skill_gap_screen.dart';
import '../interview/interview_prep_screen.dart';
import '../analytics/career_analytics_screen.dart';
import '../roadmap/learning_roadmap_screen.dart';
import '../chatbot/ai_chatbot_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final recommendController = Get.find<RecommendController>();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Container(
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
            child: AnimationLimiter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: AnimationConfiguration.toStaggeredList(
                  duration: const Duration(milliseconds: 600),
                  childAnimationBuilder: (widget) => SlideAnimation(
                    verticalOffset: 50.0,
                    child: FadeInAnimation(child: widget),
                  ),
                  children: [
                    _buildHeader(authController, recommendController),
                    const SizedBox(height: 10),
                    _buildOfflineBanner(recommendController),
                    const SizedBox(height: 15),
                    _buildDailySkillByte(authController),
                    const SizedBox(height: 25),
                    _buildAIProgressCard(recommendController),
                    const SizedBox(height: 25),
                    _buildProfessionalFeatures(recommendController),
                    const SizedBox(height: 25),
                    _buildStatsGrid(recommendController),
                    const SizedBox(height: 25),
                    _buildCompanyInsights(recommendController),
                    const SizedBox(height: 25),
                    _buildJobsSection(recommendController),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AuthController authController, RecommendController rc) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Obx(() => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Assalam-o-Alaikum,',
                  style: TextStyle(color: Colors.white70)),
              Text(
                authController.userName.value.isEmpty
                    ? 'Future Developer'
                    : authController.userName.value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  if (authController.userSkills.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(right: 6),
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        authController.userSkills.first.name,
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  // Live data source badge
                  Obx(() {
                    if (rc.dataSource.value.isEmpty) return const SizedBox.shrink();
                    final isLive = rc.dataSource.value != 'Cache';
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: isLive
                            ? AppColors.success.withValues(alpha: 0.2)
                            : AppColors.warning.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isLive ? Icons.wifi : Icons.wifi_off,
                            size: 10,
                            color: isLive ? AppColors.success : AppColors.warning,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            isLive ? 'LIVE' : 'CACHED',
                            style: TextStyle(
                              color: isLive ? AppColors.success : AppColors.warning,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ],
          )),
        ),
        Row(
          children: [
            GestureDetector(
              onTap: () => Get.toNamed('/settings'),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.cardBg.withValues(alpha: 0.6),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.1),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.settings,
                  color: AppColors.accent,
                  size: 22,
                ),
              ),
            ),
            const SizedBox(width: 12),
            GestureDetector(
              onTap: () => Get.to(() => ProfileScreen()),
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.accent, width: 2),
                ),
                child: const CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.cardBg,
                  child: Icon(Icons.person, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Offline / Cache banner
  Widget _buildOfflineBanner(RecommendController controller) {
    return Obx(() {
      if (controller.apiError.value.isNotEmpty) {
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.error.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              const Icon(Icons.cloud_off, color: AppColors.error, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  controller.apiError.value,
                  style: const TextStyle(color: AppColors.error, fontSize: 12),
                ),
              ),
              GestureDetector(
                onTap: () => controller.retryFetch(),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Retry',
                    style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        );
      }
      if (controller.isUsingCache.value) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.warning.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.warning.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              const Icon(Icons.wifi_off, color: AppColors.warning, size: 16),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Offline Mode — Showing cached results',
                  style: TextStyle(color: AppColors.warning, fontSize: 11),
                ),
              ),
              GestureDetector(
                onTap: () => controller.retryFetch(),
                child: const Icon(Icons.refresh, color: AppColors.warning, size: 18),
              ),
            ],
          ),
        );
      }
      return const SizedBox.shrink();
    });
  }

  Widget _buildDailySkillByte(AuthController authController) {
    return Obx(() {
      final userSkillNames = authController.userSkills.map((s) => s.name).toList();
      final dailyByte = DailySkillByte.generateForSkills(userSkillNames);

      return GestureDetector(
        onTap: () {
          Get.snackbar(
            '${dailyByte.icon} ${dailyByte.title}',
            dailyByte.content,
            backgroundColor: AppColors.accent.withValues(alpha: 0.9),
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            margin: const EdgeInsets.all(16),
            borderRadius: 12,
            duration: const Duration(seconds: 5),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.accent.withValues(alpha: 0.2),
                AppColors.warning.withValues(alpha: 0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.accent.withValues(alpha: 0.3),
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  dailyByte.icon,
                  style: const TextStyle(fontSize: 28),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'DAILY SKILL BYTE',
                            style: TextStyle(
                              color: AppColors.accent,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            dailyByte.category,
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 8,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      dailyByte.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dailyByte.content,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 11,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.touch_app,
                color: AppColors.accent.withValues(alpha: 0.6),
                size: 20,
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildAIProgressCard(RecommendController controller) {
    return Obx(() {
      final totalJobs = controller.recommendations.length;
      final matchingJobs =
          controller.recommendations.where((j) => j.matchPercentage > 0).length;
      final avgMatch = totalJobs > 0
          ? controller.recommendations
                  .fold<double>(0, (sum, j) => sum + j.matchPercentage) /
              totalJobs
          : 0.0;
      final readiness = (avgMatch / 100).clamp(0.0, 1.0);

      return PremiumGlassCard(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              CircularPercentIndicator(
                radius: 50.0,
                lineWidth: 10.0,
                percent: readiness,
                animation: true,
                center: Text(
                  '${(readiness * 100).toInt()}%',
                  style: const TextStyle(
                    color: AppColors.accent,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                progressColor: AppColors.primary,
                backgroundColor: Colors.white10,
                circularStrokeCap: CircularStrokeCap.round,
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Career Readiness',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '$matchingJobs of $totalJobs jobs match your skills',
                      style: const TextStyle(
                          color: Colors.greenAccent, fontSize: 12),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () => Get.to(() => const RecommendView()),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                      ),
                      child: const Text(
                        'View All Jobs',
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildProfessionalFeatures(RecommendController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '🚀 Professional Tools',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildFeatureCard(
                'AI Chatbot',
                'Career assistant',
                Icons.chat_bubble,
                AppColors.accent,
                () => Get.to(() => const AIChatbotScreen()),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildFeatureCard(
                'Interview Prep',
                'Practice questions',
                Icons.psychology,
                AppColors.primary,
                () => Get.to(() => const InterviewPrepScreen()),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _buildFeatureCard(
                'Analytics',
                'Skill insights',
                Icons.analytics,
                AppColors.success,
                () => Get.to(() => const CareerAnalyticsScreen()),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildFeatureCard(
                'Roadmap',
                'Learning paths',
                Icons.route,
                AppColors.warning,
                () => Get.to(() => const LearningRoadmapScreen()),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFeatureCard(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              color.withValues(alpha: 0.2),
              color.withValues(alpha: 0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.6),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsGrid(RecommendController controller) {
    return Obx(() {
      final skillCount = controller.userSkills.length;
      final perfectMatches =
          controller.recommendations.where((j) => j.matchPercentage == 100).length;
      final partialMatches =
          controller.recommendations.where((j) => j.matchPercentage > 0 && j.matchPercentage < 100).length;

      return Row(
        children: [
          Expanded(
            child: _buildSmallStatCard(
              'My Skills',
              '$skillCount',
              Icons.star,
              AppColors.accent,
              () => Get.to(() => ProfileScreen()),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _buildSmallStatCard(
              'Perfect',
              '$perfectMatches',
              Icons.verified,
              AppColors.success,
              () => Get.to(() => const RecommendView()),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _buildSmallStatCard(
              'Partial',
              '$partialMatches',
              Icons.analytics,
              AppColors.warning,
              () => Get.to(() => const RecommendView()),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildSmallStatCard(
    String title,
    String val,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(color: Colors.white60, fontSize: 11),
            ),
            Text(
              val,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompanyInsights(RecommendController controller) {
    return Obx(() {
      final companyMap = AIEngine.getCompanyInsights(
        controller.userSkills.toList(),
        controller.recommendations.toList(),
      );

      if (companyMap.isEmpty) return const SizedBox.shrink();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '🏢 Companies Looking for You',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 110,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: companyMap.keys.length,
              itemBuilder: (context, index) {
                final company = companyMap.keys.elementAt(index);
                final jobs = companyMap[company]!;
                return GestureDetector(
                  onTap: () => GoogleSearchService.openCompanyCareers(company),
                  child: Container(
                    width: 140,
                    margin: const EdgeInsets.only(right: 10),
                    child: GlassCard(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 28, height: 28,
                                decoration: BoxDecoration(
                                  color: AppColors.accent.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Text(
                                    company.isNotEmpty ? company[0].toUpperCase() : '?',
                                    style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold, fontSize: 14),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  company,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${jobs.length} ${jobs.length == 1 ? "role" : "roles"}',
                            style: TextStyle(
                              color: AppColors.primary.withValues(alpha: 0.8),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.search, size: 10, color: AppColors.accent.withValues(alpha: 0.6)),
                              const SizedBox(width: 3),
                              Text(
                                'View Careers',
                                style: TextStyle(
                                  color: AppColors.accent.withValues(alpha: 0.6),
                                  fontSize: 9,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      );
    });
  }

  Widget _buildJobsSection(RecommendController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'AI Recommended Jobs',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            GestureDetector(
              onTap: () => Get.to(() => const RecommendView()),
              child: const Text(
                'See All →',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        Obx(() {
          // Shimmer loading state
          if (controller.isApiLoading.value) {
            return Column(
              children: List.generate(3, (_) => const JobCardShimmer()),
            );
          }

          // Empty state
          if (controller.recommendations.isEmpty) {
            return Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.cardBg.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Icon(Icons.work_off, color: Colors.white30, size: 48),
                  const SizedBox(height: 12),
                  const Text(
                    'No jobs found yet',
                    style: TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () => controller.retryFetch(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Search Jobs',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          // Show top 3 jobs
          final topJobs = controller.recommendations.take(3).toList();
          return Column(
            children:
                topJobs.map((job) => _buildJobCard(job, controller)).toList(),
          );
        }),
      ],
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
            'You have all the skills for ${job.title} at ${job.company}!',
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
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: AppColors.cardBg.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    color: _getMatchColor(job.matchPercentage)
                        .withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      job.company.isNotEmpty ? job.company[0].toUpperCase() : '?',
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
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${job.company}  •  ${job.salary}',
                        style:
                            const TextStyle(color: Colors.white54, fontSize: 12),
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
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getMatchColor(job.matchPercentage)
                        .withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _getMatchColor(job.matchPercentage)
                          .withValues(alpha: 0.4),
                    ),
                  ),
                  child: Text(
                    '${job.matchPercentage.toInt()}%',
                    style: TextStyle(
                      color: _getMatchColor(job.matchPercentage),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            if (job.missingSkills.isNotEmpty) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.info_outline,
                      color: AppColors.warning.withValues(alpha: 0.7),
                      size: 12),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Missing: ${job.missingSkills.join(", ")}',
                      style: TextStyle(
                        color: AppColors.warning.withValues(alpha: 0.7),
                        fontSize: 11,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ],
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
