class JobModel {
  final String title;
  final String company;
  final List<String> requiredSkills;
  final String salary;
  final String description;
  final String fullDescription; // Full API description for keyword extraction
  final List<String> hiringCompanies;
  double matchPercentage;
  List<String> missingSkills;
  double weightedMatchPercentage; // Considers skill levels

  // ─── New API Fields ──────────────────────────────────────────────
  final String location;
  final String logoUrl;
  final String applyUrl;
  final String sourceApi; // "JSearch", "Adzuna", or "Cache"
  final String postedDate;
  final bool isRemote;

  JobModel({
    required this.title,
    required this.company,
    required this.requiredSkills,
    required this.salary,
    this.description = '',
    this.fullDescription = '',
    this.hiringCompanies = const [],
    this.matchPercentage = 0.0,
    this.missingSkills = const [],
    this.weightedMatchPercentage = 0.0,
    this.location = '',
    this.logoUrl = '',
    this.applyUrl = '',
    this.sourceApi = '',
    this.postedDate = '',
    this.isRemote = false,
  });

  /// Create from JSON (API response or cache)
  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      title: json['title'] ?? '',
      company: json['company'] ?? '',
      requiredSkills: List<String>.from(json['requiredSkills'] ?? []),
      salary: json['salary'] ?? 'Competitive',
      description: json['description'] ?? '',
      fullDescription: json['fullDescription'] ?? '',
      hiringCompanies: List<String>.from(json['hiringCompanies'] ?? []),
      matchPercentage: (json['matchPercentage'] ?? 0.0).toDouble(),
      missingSkills: List<String>.from(json['missingSkills'] ?? []),
      weightedMatchPercentage:
          (json['weightedMatchPercentage'] ?? 0.0).toDouble(),
      location: json['location'] ?? '',
      logoUrl: json['logoUrl'] ?? '',
      applyUrl: json['applyUrl'] ?? '',
      sourceApi: json['sourceApi'] ?? '',
      postedDate: json['postedDate'] ?? '',
      isRemote: json['isRemote'] ?? false,
    );
  }

  /// Convert to JSON for caching
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'company': company,
      'requiredSkills': requiredSkills,
      'salary': salary,
      'description': description,
      'fullDescription': fullDescription,
      'hiringCompanies': hiringCompanies,
      'matchPercentage': matchPercentage,
      'missingSkills': missingSkills,
      'weightedMatchPercentage': weightedMatchPercentage,
      'location': location,
      'logoUrl': logoUrl,
      'applyUrl': applyUrl,
      'sourceApi': sourceApi,
      'postedDate': postedDate,
      'isRemote': isRemote,
    };
  }

  /// Create a copy with updated skills (after AI keyword extraction)
  JobModel copyWithSkills({
    List<String>? requiredSkills,
    double? matchPercentage,
    double? weightedMatchPercentage,
    List<String>? missingSkills,
  }) {
    return JobModel(
      title: title,
      company: company,
      requiredSkills: requiredSkills ?? this.requiredSkills,
      salary: salary,
      description: description,
      fullDescription: fullDescription,
      hiringCompanies: hiringCompanies,
      matchPercentage: matchPercentage ?? this.matchPercentage,
      missingSkills: missingSkills ?? this.missingSkills,
      weightedMatchPercentage:
          weightedMatchPercentage ?? this.weightedMatchPercentage,
      location: location,
      logoUrl: logoUrl,
      applyUrl: applyUrl,
      sourceApi: sourceApi,
      postedDate: postedDate,
      isRemote: isRemote,
    );
  }
}
