import 'skill_model.dart';

class SalaryEstimate {
  final double minSalary;
  final double maxSalary;
  final double averageSalary;
  final String currency;
  final String experienceLevel;
  final List<String> topPayingSkills;
  final Map<String, double> skillContributions;

  SalaryEstimate({
    required this.minSalary,
    required this.maxSalary,
    required this.averageSalary,
    this.currency = 'USD',
    required this.experienceLevel,
    required this.topPayingSkills,
    required this.skillContributions,
  });

  String get formattedRange => '\$${_formatSalary(minSalary)} - \$${_formatSalary(maxSalary)}';
  String get formattedAverage => '\$${_formatSalary(averageSalary)}';

  String _formatSalary(double amount) {
    if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(0)}k';
    }
    return amount.toStringAsFixed(0);
  }

  /// Calculate salary estimate based on user's skills
  static SalaryEstimate calculateFromSkills(List<SkillModel> skills) {
    if (skills.isEmpty) {
      return SalaryEstimate(
        minSalary: 40000,
        maxSalary: 60000,
        averageSalary: 50000,
        experienceLevel: 'Entry Level',
        topPayingSkills: [],
        skillContributions: {},
      );
    }

    // Base salary by experience level
    final avgLevel = _calculateAverageLevel(skills);
    double baseSalary = _getBaseSalary(avgLevel);

    // Skill value mapping (annual salary contribution in USD)
    final skillValues = _getSkillValues();

    // Calculate contributions
    final Map<String, double> contributions = {};
    double totalBonus = 0;

    for (var skill in skills) {
      final skillName = skill.name.toLowerCase();
      double skillValue = 0;

      // Find matching skill value
      for (var entry in skillValues.entries) {
        if (skillName.contains(entry.key.toLowerCase())) {
          skillValue = entry.value;
          break;
        }
      }

      // Apply level multiplier
      final levelMultiplier = _getLevelMultiplier(skill.level);
      final contribution = skillValue * levelMultiplier;
      
      contributions[skill.name] = contribution;
      totalBonus += contribution;
    }

    // Calculate final salary
    final averageSalary = baseSalary + totalBonus;
    final minSalary = averageSalary * 0.85; // -15%
    final maxSalary = averageSalary * 1.25; // +25%

    // Get top paying skills
    final sortedSkills = contributions.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final topPayingSkills = sortedSkills.take(3).map((e) => e.key).toList();

    return SalaryEstimate(
      minSalary: minSalary,
      maxSalary: maxSalary,
      averageSalary: averageSalary,
      experienceLevel: _getExperienceLevel(avgLevel),
      topPayingSkills: topPayingSkills,
      skillContributions: contributions,
    );
  }

  static double _calculateAverageLevel(List<SkillModel> skills) {
    if (skills.isEmpty) return 0.5;
    
    final total = skills.fold<double>(0, (sum, skill) {
      switch (skill.level) {
        case SkillLevel.beginner:
          return sum + 0.33;
        case SkillLevel.intermediate:
          return sum + 0.66;
        case SkillLevel.expert:
          return sum + 1.0;
      }
    });
    
    return total / skills.length;
  }

  static double _getBaseSalary(double avgLevel) {
    if (avgLevel < 0.4) return 50000; // Entry level
    if (avgLevel < 0.7) return 75000; // Mid level
    return 100000; // Senior level
  }

  static String _getExperienceLevel(double avgLevel) {
    if (avgLevel < 0.4) return 'Entry Level';
    if (avgLevel < 0.7) return 'Mid Level';
    return 'Senior Level';
  }

  static double _getLevelMultiplier(SkillLevel level) {
    switch (level) {
      case SkillLevel.beginner:
        return 0.5;
      case SkillLevel.intermediate:
        return 0.75;
      case SkillLevel.expert:
        return 1.0;
    }
  }

  static Map<String, double> _getSkillValues() {
    return {
      // Mobile Development
      'Flutter': 15000,
      'Dart': 12000,
      'React Native': 14000,
      'Swift': 16000,
      'Kotlin': 15000,
      'Android': 13000,
      'iOS': 16000,
      
      // Web Development
      'React': 14000,
      'Angular': 13000,
      'Vue': 12000,
      'JavaScript': 10000,
      'TypeScript': 13000,
      'Node.js': 14000,
      'HTML': 5000,
      'CSS': 5000,
      
      // Backend
      'Python': 15000,
      'Java': 14000,
      'Go': 18000,
      'Rust': 20000,
      'PHP': 10000,
      'Ruby': 12000,
      'C++': 17000,
      'C#': 14000,
      
      // Databases
      'SQL': 10000,
      'PostgreSQL': 12000,
      'MongoDB': 13000,
      'Redis': 11000,
      'MySQL': 10000,
      
      // Cloud & DevOps
      'AWS': 18000,
      'Azure': 17000,
      'GCP': 17000,
      'Docker': 13000,
      'Kubernetes': 20000,
      'CI/CD': 12000,
      'Jenkins': 10000,
      'Terraform': 15000,
      
      // Data & AI
      'Machine Learning': 22000,
      'TensorFlow': 20000,
      'PyTorch': 20000,
      'Data Science': 20000,
      'AI': 25000,
      'Deep Learning': 23000,
      'NLP': 21000,
      
      // Tools & Others
      'Git': 8000,
      'Firebase': 10000,
      'API Integration': 9000,
      'REST API': 9000,
      'GraphQL': 12000,
      'UI Design': 10000,
      'Figma': 8000,
      'Postman': 6000,
    };
  }
}
