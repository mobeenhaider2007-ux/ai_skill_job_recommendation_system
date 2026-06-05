class SkillGapResult {
  final String jobTitle;
  final String company;
  final double matchPercentage;
  final List<String> matchedSkills;
  final List<String> missingSkills;

  SkillGapResult({
    required this.jobTitle,
    required this.company,
    required this.matchPercentage,
    required this.matchedSkills,
    required this.missingSkills,
  });

  /// How many more percent the user needs to fully qualify
  double get gapPercentage => 100.0 - matchPercentage;

  /// Whether the user is fully qualified for this job
  bool get isFullyQualified => missingSkills.isEmpty;
}
