enum SkillLevel {
  beginner,
  intermediate,
  expert;

  String get displayName {
    switch (this) {
      case SkillLevel.beginner:
        return 'Beginner';
      case SkillLevel.intermediate:
        return 'Intermediate';
      case SkillLevel.expert:
        return 'Expert';
    }
  }

  /// Weight for matching algorithm
  /// Beginner: 50%, Intermediate: 75%, Expert: 100%
  double get weight {
    switch (this) {
      case SkillLevel.beginner:
        return 0.5;
      case SkillLevel.intermediate:
        return 0.75;
      case SkillLevel.expert:
        return 1.0;
    }
  }

  /// Color for UI display
  String get colorCode {
    switch (this) {
      case SkillLevel.beginner:
        return '#FBBf24'; // Warning yellow
      case SkillLevel.intermediate:
        return '#6C63FF'; // Primary purple
      case SkillLevel.expert:
        return '#22C55E'; // Success green
    }
  }
}

class SkillModel {
  final String name;
  final SkillLevel level;

  SkillModel({
    required this.name,
    required this.level,
  });

  /// Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'level': level.name,
    };
  }

  /// Create from JSON
  factory SkillModel.fromJson(Map<String, dynamic> json) {
    return SkillModel(
      name: json['name'] as String,
      level: SkillLevel.values.firstWhere(
        (e) => e.name == json['level'],
        orElse: () => SkillLevel.intermediate,
      ),
    );
  }

  /// Create a copy with updated fields
  SkillModel copyWith({
    String? name,
    SkillLevel? level,
  }) {
    return SkillModel(
      name: name ?? this.name,
      level: level ?? this.level,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SkillModel &&
        other.name.toLowerCase() == name.toLowerCase();
  }

  @override
  int get hashCode => name.toLowerCase().hashCode;

  @override
  String toString() => '$name (${level.displayName})';
}
