import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../models/job_models.dart';
import '../models/skill_model.dart';
import '../services/ai_engine.dart';
import '../services/job_api_service.dart';
import '../services/cache_service.dart';

class RecommendController extends GetxController {
  final _storage = GetStorage();
  final _jobApiService = JobApiService();

  // ─── Observable State ─────────────────────────────────────────────
  var isLoading = false.obs;
  var isApiLoading = false.obs; // For shimmer loading state
  var apiError = ''.obs; // Error message from API
  var isOffline = false.obs; // Whether showing cached data
  var isUsingCache = false.obs; // Whether current data is from cache
  var isCVParsing = false.obs; // CV parsing state
  var dataSource = ''.obs; // "JSearch", "Adzuna", "Cache", or ""
  var locationPreference = 'Remote'.obs; // User's location preference

  var recommendations = <JobModel>[].obs;
  var liveJobs = <JobModel>[].obs; // Raw API results before AI processing

  /// Reactive skill list with levels
  var userSkills = <SkillModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadSkillsFromStorage();
    _loadLocationPreference();

    // Auto-refresh jobs when skills or location changes
    ever(userSkills, (_) => fetchLiveJobs());
    ever(locationPreference, (_) => fetchLiveJobs());

    // Initial fetch
    fetchLiveJobs();
  }

  /// Load persisted skills from local storage.
  void _loadSkillsFromStorage() {
    final savedSkills = _storage.read<List>('userSkills');
    if (savedSkills != null && savedSkills.isNotEmpty) {
      userSkills.assignAll(
        savedSkills
            .map((s) =>
                SkillModel.fromJson(Map<String, dynamic>.from(s as Map)))
            .toList(),
      );
    }
  }

  /// Load location preference from storage
  void _loadLocationPreference() {
    locationPreference.value = _storage.read('locationPreference') ?? 'Remote';
  }

  /// Save current skills to local storage.
  void _saveSkillsToStorage() {
    _storage.write('userSkills', userSkills.map((s) => s.toJson()).toList());
  }

  /// Initialize skills from login (first time setup)
  void initializeSkills(List<SkillModel> skills) {
    userSkills.assignAll(skills);
    _saveSkillsToStorage();
    // fetchLiveJobs will be triggered by `ever` listener
  }

  /// Set location preference
  void setLocationPreference(String location) {
    locationPreference.value = location;
    _storage.write('locationPreference', location);
    // fetchLiveJobs will be triggered by `ever` listener
  }

  /// Filter jobs by location preference
  List<JobModel> _filterByLocation(List<JobModel> jobs) {
    if (locationPreference.value == 'Remote') {
      // Show all jobs, prioritize remote
      return jobs;
    }

    // Filter jobs matching location or remote
    return jobs.where((job) {
      final jobLocation = job.location.toLowerCase();
      final preferredLocation = locationPreference.value.toLowerCase();
      
      return job.isRemote || 
             jobLocation.contains(preferredLocation) ||
             jobLocation.contains('remote') ||
             jobLocation.isEmpty; // Include jobs without location specified
    }).toList();
  }

  // ─── Live API Fetch ───────────────────────────────────────────────

  /// Fetches live job data from APIs, processes through AI engine,
  /// and falls back to cache on failure.
  Future<void> fetchLiveJobs() async {
    print('\n🚀 [Controller] fetchLiveJobs() called');
    print('📊 [Controller] User skills: ${userSkills.map((s) => s.name).toList()}');
    print('📍 [Controller] Location preference: ${locationPreference.value}');

    if (userSkills.isEmpty) {
      print('⚠️ [Controller] No skills, skipping fetch');
      recommendations.clear();
      liveJobs.clear();
      isLoading.value = false;
      isApiLoading.value = false;
      return;
    }

    isApiLoading.value = true;
    isLoading.value = true;
    apiError.value = '';
    isOffline.value = false;
    isUsingCache.value = false;

    try {
      // Check internet connectivity
      print('🌐 [Controller] Checking internet connectivity...');
      final connectivityResult = await Connectivity().checkConnectivity();
      final hasInternet = !connectivityResult.contains(ConnectivityResult.none);
      print('🌐 [Controller] Has internet: $hasInternet');

      if (!hasInternet) {
        print('⚠️ [Controller] No internet, loading cached data');
        apiError.value = 'No internet connection';
        // No internet — use cached data
        _loadCachedData();
        return;
      }

      // Fetch live jobs from APIs (JSearch → Adzuna fallback)
      print('📡 [Controller] Fetching jobs from API...');
      final skillNames = userSkills.map((s) => s.name).toList();
      final apiJobs = await _jobApiService.searchJobsBySkills(skillNames);

      if (apiJobs.isNotEmpty) {
        print('✅ [Controller] Received ${apiJobs.length} jobs from API');
        // Process through AI engine for keyword extraction & matching
        final processedJobs = AIEngine.enhancedMatchWithDescriptions(
          userSkills.toList(),
          apiJobs,
        );
        print('🧠 [Controller] AI processed ${processedJobs.length} jobs');

        // Filter by location preference
        final filteredJobs = _filterByLocation(processedJobs);
        print('📍 [Controller] Filtered to ${filteredJobs.length} jobs for ${locationPreference.value}');

        liveJobs.assignAll(apiJobs);
        recommendations.assignAll(filteredJobs);
        dataSource.value = apiJobs.first.sourceApi;

        // Cache successful results
        CacheService.cacheJobs(filteredJobs);
        print('💾 [Controller] Jobs cached successfully');
      } else {
        print('⚠️ [Controller] API returned 0 jobs, loading cache');
        apiError.value = 'No jobs found for your skills. Try adding more skills or check back later.';
        // API returned empty results — try cache
        _loadCachedData();
      }
    } catch (e, stackTrace) {
      // API failed — fall back to cache
      print('❌ [Controller] Error fetching jobs: $e');
      print('❌ [Controller] Stack trace: $stackTrace');
      
      // Extract meaningful error message
      String errorMessage = 'Could not fetch live jobs';
      if (e.toString().contains('401')) {
        errorMessage = 'API Authentication Failed (401) - Check your API keys in api_config.dart';
      } else if (e.toString().contains('403')) {
        errorMessage = 'API Access Forbidden (403) - Check your API permissions';
      } else if (e.toString().contains('429')) {
        errorMessage = 'API Rate Limit Exceeded (429) - Try again later';
      } else if (e.toString().contains('TimeoutException')) {
        errorMessage = 'Request Timeout - Check your internet connection';
      } else if (e.toString().contains('SocketException')) {
        errorMessage = 'Network Error - Cannot reach API servers';
      } else if (e.toString().contains('FormatException')) {
        errorMessage = 'Invalid API Response - API may be down';
      }
      
      apiError.value = '$errorMessage. Showing cached data.';
      _loadCachedData();
    } finally {
      isApiLoading.value = false;
      isLoading.value = false;
      print('🏁 [Controller] fetchLiveJobs() completed\n');
    }
  }

  /// Loads cached data as a fallback
  void _loadCachedData() {
    print('💾 [Controller] Loading cached data...');
    if (CacheService.hasCachedData()) {
      final cachedJobs = CacheService.getCachedJobs();
      print('💾 [Controller] Found ${cachedJobs.length} cached jobs');
      if (cachedJobs.isNotEmpty) {
        // Re-run AI matching on cached data with current skills
        final processedJobs = AIEngine.enhancedMatchWithDescriptions(
          userSkills.toList(),
          cachedJobs,
        );
        
        // Filter by location preference
        final filteredJobs = _filterByLocation(processedJobs);
        print('💾 [Controller] Showing ${filteredJobs.length} cached jobs');
        
        recommendations.assignAll(filteredJobs);
        isUsingCache.value = true;
        isOffline.value = true;
        dataSource.value = 'Cache';
      } else {
        print('⚠️ [Controller] Cached jobs list is empty');
        apiError.value =
            'No internet connection and no cached data available.';
      }
    } else {
      print('⚠️ [Controller] No cached data found');
      apiError.value = 'No internet connection and no cached data available.';
      isOffline.value = true;
    }

    isApiLoading.value = false;
    isLoading.value = false;
  }

  /// Retry fetching live data
  Future<void> retryFetch() async {
    apiError.value = '';
    await fetchLiveJobs();
  }

  // ─── Legacy method for compatibility ──────────────────────────────

  void fetchRecommendations() {
    fetchLiveJobs();
  }

  // ─── Skill Management ─────────────────────────────────────────────

  /// Add a skill with level, persist it, and refresh all job matches.
  void addSkill(String skillName, SkillLevel level) {
    final newSkill = SkillModel(name: skillName, level: level);
    if (!userSkills.contains(newSkill)) {
      userSkills.add(newSkill);
      _saveSkillsToStorage();
      // fetchLiveJobs will be triggered by `ever` listener
    }
  }

  /// Update skill level
  void updateSkillLevel(String skillName, SkillLevel newLevel) {
    final index = userSkills.indexWhere(
      (s) => s.name.toLowerCase() == skillName.toLowerCase(),
    );
    if (index != -1) {
      userSkills[index] = userSkills[index].copyWith(level: newLevel);
      _saveSkillsToStorage();
      // fetchLiveJobs will be triggered by `ever` listener
    }
  }

  /// Remove a skill, persist the change, and refresh all job matches.
  void removeSkill(SkillModel skill) {
    userSkills.remove(skill);
    _saveSkillsToStorage();
    // fetchLiveJobs will be triggered by `ever` listener
  }

  /// Get missing skills for a specific job.
  List<String> getMissingSkills(JobModel job) {
    final userSkillNames =
        userSkills.map((s) => s.name.toLowerCase()).toList();
    return job.requiredSkills
        .where((skill) => !userSkillNames.contains(skill.toLowerCase()))
        .toList();
  }

  /// Mock CV Parser - Simulates AI parsing of resume
  Future<void> parseCV() async {
    isCVParsing.value = true;

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 2));

    // Mock parsed skills from CV
    final parsedSkills = [
      SkillModel(name: 'Flutter', level: SkillLevel.expert),
      SkillModel(name: 'Dart', level: SkillLevel.expert),
      SkillModel(name: 'Firebase', level: SkillLevel.intermediate),
      SkillModel(name: 'Git', level: SkillLevel.intermediate),
      SkillModel(name: 'API Integration', level: SkillLevel.expert),
      SkillModel(name: 'Python', level: SkillLevel.beginner),
      SkillModel(name: 'UI Design', level: SkillLevel.intermediate),
    ];

    // Add only new skills
    for (var skill in parsedSkills) {
      if (!userSkills.contains(skill)) {
        userSkills.add(skill);
      }
    }

    _saveSkillsToStorage();
    isCVParsing.value = false;

    // Show success feedback
    Get.snackbar(
      '✅ Skills Updated',
      'Live job search refreshing with your new skills...',
      backgroundColor: const Color(0xFF22C55E).withValues(alpha: 0.9),
      colorText: const Color(0xFFFFFFFF),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
    );
  }
}
