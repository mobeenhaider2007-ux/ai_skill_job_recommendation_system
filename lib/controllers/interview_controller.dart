import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../data/mock_interview_data.dart';

/// Controller for AI Interview Preparation
/// Uses static data - No API calls required
class InterviewController extends GetxController {
  final _storage = GetStorage();

  // ═══════════════════════════════════════════════════════════════
  // OBSERVABLE STATE
  // ═══════════════════════════════════════════════════════════════

  /// All interview questions (static data)
  var allQuestions = <Map<String, String>>[].obs;

  /// Filtered questions based on selected category
  var filteredQuestions = <Map<String, String>>[].obs;

  /// Selected category filter
  var selectedCategory = 'All'.obs;

  /// Practice mode state
  var isPracticeMode = false.obs;

  /// Current question index in practice mode
  var currentQuestionIndex = 0.obs;

  /// Whether answer is revealed in practice mode
  var isAnswerRevealed = false.obs;

  /// Completed questions (for tracking progress)
  var completedQuestions = <int>[].obs;

  /// Available categories
  var categories = <String>[].obs;

  // ═══════════════════════════════════════════════════════════════
  // LIFECYCLE
  // ═══════════════════════════════════════════════════════════════

  @override
  void onInit() {
    super.onInit();
    _loadStaticData();
    _loadProgress();
  }

  /// Load static interview questions
  void _loadStaticData() {
    // Load all questions from static data
    allQuestions.value = MockInterviewData.interviewQuestions;
    filteredQuestions.value = allQuestions;

    // Load categories
    categories.value = ['All', ...MockInterviewData.getAllCategories()];
  }

  /// Load user progress from storage
  void _loadProgress() {
    final saved = _storage.read<List>('completedInterviewQuestions');
    if (saved != null) {
      completedQuestions.value = List<int>.from(saved);
    }
  }

  /// Save progress to storage
  void _saveProgress() {
    _storage.write('completedInterviewQuestions', completedQuestions);
  }

  // ═══════════════════════════════════════════════════════════════
  // FILTERING & SEARCH
  // ═══════════════════════════════════════════════════════════════

  /// Filter questions by category
  void filterByCategory(String category) {
    selectedCategory.value = category;

    if (category == 'All') {
      filteredQuestions.value = allQuestions;
    } else {
      filteredQuestions.value = allQuestions
          .where((q) => q['category'] == category)
          .toList();
    }

    // Reset practice mode when filter changes
    if (isPracticeMode.value) {
      currentQuestionIndex.value = 0;
      isAnswerRevealed.value = false;
    }
  }

  /// Search questions by keyword
  void searchQuestions(String query) {
    if (query.isEmpty) {
      filterByCategory(selectedCategory.value);
      return;
    }

    final lowerQuery = query.toLowerCase();
    filteredQuestions.value = allQuestions.where((q) {
      final question = q['question']!.toLowerCase();
      final answer = q['answer']!.toLowerCase();
      final category = q['category']!.toLowerCase();
      
      return question.contains(lowerQuery) ||
             answer.contains(lowerQuery) ||
             category.contains(lowerQuery);
    }).toList();
  }

  // ═══════════════════════════════════════════════════════════════
  // PRACTICE MODE
  // ═══════════════════════════════════════════════════════════════

  /// Toggle practice mode
  void togglePracticeMode() {
    isPracticeMode.value = !isPracticeMode.value;
    
    if (isPracticeMode.value) {
      // Shuffle questions for practice
      filteredQuestions.shuffle();
      currentQuestionIndex.value = 0;
      isAnswerRevealed.value = false;
    }
  }

  /// Get current question in practice mode
  Map<String, String>? getCurrentQuestion() {
    if (filteredQuestions.isEmpty) return null;
    if (currentQuestionIndex.value >= filteredQuestions.length) return null;
    
    return filteredQuestions[currentQuestionIndex.value];
  }

  /// Reveal answer in practice mode
  void revealAnswer() {
    isAnswerRevealed.value = true;
  }

  /// Go to next question in practice mode
  void nextQuestion() {
    if (currentQuestionIndex.value < filteredQuestions.length - 1) {
      currentQuestionIndex.value++;
      isAnswerRevealed.value = false;
    } else {
      // Reached end of questions
      Get.snackbar(
        '🎉 Practice Complete!',
        'You\'ve reviewed all questions in this category',
        backgroundColor: const Color(0xFF22C55E).withValues(alpha: 0.9),
        colorText: const Color(0xFFFFFFFF),
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        duration: const Duration(seconds: 3),
      );
      
      // Restart from beginning
      currentQuestionIndex.value = 0;
      isAnswerRevealed.value = false;
      filteredQuestions.shuffle();
    }
  }

  /// Go to previous question in practice mode
  void previousQuestion() {
    if (currentQuestionIndex.value > 0) {
      currentQuestionIndex.value--;
      isAnswerRevealed.value = false;
    }
  }

  /// Mark question as completed
  void markAsCompleted(int questionIndex) {
    if (!completedQuestions.contains(questionIndex)) {
      completedQuestions.add(questionIndex);
      _saveProgress();
    }
  }

  /// Check if question is completed
  bool isQuestionCompleted(int questionIndex) {
    return completedQuestions.contains(questionIndex);
  }

  /// Get completion percentage
  int getCompletionPercentage() {
    if (allQuestions.isEmpty) return 0;
    return ((completedQuestions.length / allQuestions.length) * 100).round();
  }

  /// Reset progress
  void resetProgress() {
    completedQuestions.clear();
    _saveProgress();
    
    Get.snackbar(
      '🔄 Progress Reset',
      'All completed questions have been cleared',
      backgroundColor: const Color(0xFF3B82F6).withValues(alpha: 0.9),
      colorText: const Color(0xFFFFFFFF),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // STATISTICS
  // ═══════════════════════════════════════════════════════════════

  /// Get total questions count
  int getTotalQuestions() => allQuestions.length;

  /// Get completed questions count
  int getCompletedCount() => completedQuestions.length;

  /// Get questions by category count
  Map<String, int> getQuestionsByCategory() {
    final Map<String, int> categoryCount = {};
    
    for (var question in allQuestions) {
      final category = question['category']!;
      categoryCount[category] = (categoryCount[category] ?? 0) + 1;
    }
    
    return categoryCount;
  }
}
