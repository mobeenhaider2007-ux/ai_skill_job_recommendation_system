import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import '../core/api_config.dart';
import '../models/job_models.dart';

/// Caches job data locally using GetStorage for offline fallback.
/// When the API fails or internet is unavailable, cached jobs are shown.
class CacheService {
  static final _storage = GetStorage();
  static const String _cacheKey = 'cached_jobs';
  static const String _cacheTimeKey = 'cached_jobs_time';

  /// Save jobs to local cache
  static void cacheJobs(List<JobModel> jobs) {
    final jsonList = jobs.map((j) => j.toJson()).toList();
    _storage.write(_cacheKey, json.encode(jsonList));
    _storage.write(_cacheTimeKey, DateTime.now().millisecondsSinceEpoch);
  }

  /// Retrieve cached jobs
  static List<JobModel> getCachedJobs() {
    final cachedData = _storage.read<String>(_cacheKey);
    if (cachedData == null || cachedData.isEmpty) return [];

    try {
      final List<dynamic> jsonList = json.decode(cachedData);
      return jsonList
          .map((j) => JobModel.fromJson(j as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  /// Check if cache is still valid (within configured time window)
  static bool isCacheValid() {
    final cachedTime = _storage.read<int>(_cacheTimeKey);
    if (cachedTime == null) return false;

    final cachedAt = DateTime.fromMillisecondsSinceEpoch(cachedTime);
    final difference = DateTime.now().difference(cachedAt).inMinutes;
    return difference < ApiConfig.cacheValidityMinutes;
  }

  /// Check if any cached data exists at all
  static bool hasCachedData() {
    final cachedData = _storage.read<String>(_cacheKey);
    return cachedData != null && cachedData.isNotEmpty;
  }

  /// Clear the cache
  static void clearCache() {
    _storage.remove(_cacheKey);
    _storage.remove(_cacheTimeKey);
  }
}
