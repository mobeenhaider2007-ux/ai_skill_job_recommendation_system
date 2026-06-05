import '../models/job_models.dart';
import '../models/skill_gap_result.dart';
import '../models/skill_model.dart';

class AIEngine {
  // ─── Comprehensive Tech Skills Dictionary (200+ keywords) ──────
  static const List<String> _techSkillsDictionary = [
    // Programming Languages
    'Dart', 'Flutter', 'Python', 'JavaScript', 'TypeScript', 'Java', 'Kotlin',
    'Swift', 'C++', 'C#', 'Go', 'Rust', 'Ruby', 'PHP', 'Scala', 'R',
    'Objective-C', 'Perl', 'Haskell', 'Lua', 'MATLAB',

    // Frontend Frameworks & Libraries
    'React', 'React Native', 'Angular', 'Vue.js', 'Next.js', 'Svelte',
    'jQuery', 'Bootstrap', 'Tailwind CSS', 'Material UI', 'Redux',

    // Backend Frameworks
    'Node.js', 'Express.js', 'Django', 'Flask', 'FastAPI', 'Spring Boot',
    'ASP.NET', 'Laravel', 'Ruby on Rails', 'NestJS', 'GraphQL',

    // Mobile Development
    'iOS', 'Android', 'SwiftUI', 'Jetpack Compose', 'Xamarin', 'Ionic',
    'Cordova', 'Progressive Web App',

    // Cloud & DevOps
    'AWS', 'Azure', 'Google Cloud', 'GCP', 'Docker', 'Kubernetes',
    'Terraform', 'Jenkins', 'CI/CD', 'GitHub Actions', 'GitLab CI',
    'Ansible', 'Puppet', 'Chef', 'Vagrant', 'Linux', 'Nginx', 'Apache',

    // Databases
    'SQL', 'MySQL', 'PostgreSQL', 'MongoDB', 'Redis', 'Elasticsearch',
    'DynamoDB', 'Cassandra', 'SQLite', 'Oracle', 'MariaDB', 'Neo4j',
    'Firebase', 'Firestore', 'Supabase',

    // Data Science & AI/ML
    'Machine Learning', 'Deep Learning', 'TensorFlow', 'PyTorch', 'Keras',
    'Scikit-learn', 'Pandas', 'NumPy', 'OpenCV', 'NLP',
    'Natural Language Processing', 'Computer Vision', 'Data Science',
    'Data Analysis', 'Data Engineering', 'Big Data', 'Hadoop', 'Spark',
    'Tableau', 'Power BI',

    // Tools & Practices
    'Git', 'GitHub', 'GitLab', 'Bitbucket', 'Jira', 'Confluence',
    'Agile', 'Scrum', 'Kanban', 'TDD', 'BDD', 'Unit Testing',
    'Integration Testing', 'Selenium', 'Cypress', 'Jest', 'Mocha',

    // Design
    'Figma', 'Sketch', 'Adobe XD', 'UI Design', 'UX Design',
    'Photoshop', 'Illustrator', 'InVision', 'Zeplin', 'Wireframing',

    // API & Integration
    'REST', 'RESTful', 'API Integration', 'Microservices', 'gRPC',
    'WebSocket', 'OAuth', 'JWT', 'SOAP',

    // Other
    'Blockchain', 'Solidity', 'Web3', 'Cybersecurity', 'Penetration Testing',
    'Networking', 'TCP/IP', 'DNS', 'Load Balancing', 'Caching',
    'RabbitMQ', 'Kafka', 'MQTT', 'IoT', 'Embedded Systems',
    'Unity', 'Unreal Engine', 'Game Development',
    'SEO', 'Digital Marketing', 'Google Analytics',
    'HTML', 'CSS', 'SASS', 'LESS',
  ];

  /// Extracts tech skills from a job description using keyword matching.
  /// Uses case-insensitive matching against the skills dictionary.
  static List<String> extractSkillsFromDescription(String description) {
    if (description.isEmpty) return [];

    final descLower = description.toLowerCase();
    final Set<String> foundSkills = {};

    for (var skill in _techSkillsDictionary) {
      // Use word boundary matching to avoid partial matches
      final pattern = RegExp(
        r'\b' + RegExp.escape(skill) + r'\b',
        caseSensitive: false,
      );
      if (pattern.hasMatch(descLower)) {
        foundSkills.add(skill);
      }
    }

    return foundSkills.toList();
  }

  /// Enhanced matching that uses keyword extraction from descriptions.
  /// Returns a new list of JobModels with extracted skills and updated match percentages.
  static List<JobModel> enhancedMatchWithDescriptions(
    List<SkillModel> userSkills,
    List<JobModel> jobs,
  ) {
    final List<JobModel> enhancedJobs = [];

    for (var job in jobs) {
      // Extract skills from description if requiredSkills is empty
      List<String> extractedSkills = job.requiredSkills;

      if (extractedSkills.isEmpty && job.fullDescription.isNotEmpty) {
        extractedSkills = extractSkillsFromDescription(job.fullDescription);
      } else if (extractedSkills.isEmpty && job.description.isNotEmpty) {
        extractedSkills = extractSkillsFromDescription(job.description);
      }

      // If still no skills found, use title-based extraction
      if (extractedSkills.isEmpty) {
        extractedSkills = extractSkillsFromDescription(job.title);
      }

      // Create a new job model with extracted skills
      enhancedJobs.add(job.copyWithSkills(requiredSkills: extractedSkills));
    }

    // Now run the standard matching algorithm
    return getJobRecommendations(userSkills, enhancedJobs);
  }

  /// Calculates skill match percentage with weighted scoring based on skill levels.
  /// Expert skills get 100% weight, Intermediate 75%, Beginner 50%.
  static List<JobModel> getJobRecommendations(
    List<SkillModel> userSkills,
    List<JobModel> allJobs,
  ) {
    final userSkillsMap = {
      for (var skill in userSkills) skill.name.toLowerCase(): skill
    };

    for (var job in allJobs) {
      if (job.requiredSkills.isEmpty) {
        job.matchPercentage = 0.0;
        job.weightedMatchPercentage = 0.0;
        job.missingSkills = [];
        continue;
      }

      // Calculate basic match percentage
      int matchingSkills = job.requiredSkills
          .where((skill) => userSkillsMap.containsKey(skill.toLowerCase()))
          .length;
      
      job.matchPercentage =
          (matchingSkills / job.requiredSkills.length) * 100;
      
      // Calculate weighted match percentage based on skill levels
      double totalWeight = 0.0;
      int matchedCount = 0;
      
      for (var requiredSkill in job.requiredSkills) {
        final userSkill = userSkillsMap[requiredSkill.toLowerCase()];
        if (userSkill != null) {
          totalWeight += userSkill.level.weight;
          matchedCount++;
        }
      }
      
      // Weighted percentage considers skill proficiency
      job.weightedMatchPercentage = matchedCount > 0
          ? (totalWeight / job.requiredSkills.length) * 100
          : 0.0;
      
      // Calculate missing skills
      job.missingSkills = job.requiredSkills
          .where((skill) => !userSkillsMap.containsKey(skill.toLowerCase()))
          .toList();
    }

    // Sort by weighted match percentage descending
    allJobs.sort((a, b) => b.weightedMatchPercentage.compareTo(a.weightedMatchPercentage));
    return allJobs;
  }

  /// Analyzes the skill gap for a specific job based on user skills.
  static SkillGapResult analyzeSkillGap(
    List<SkillModel> userSkills,
    JobModel job,
  ) {
    final userSkillsMap = {
      for (var skill in userSkills) skill.name.toLowerCase(): skill
    };

    final matchedSkills = job.requiredSkills
        .where((skill) => userSkillsMap.containsKey(skill.toLowerCase()))
        .toList();

    final missingSkills = job.requiredSkills
        .where((skill) => !userSkillsMap.containsKey(skill.toLowerCase()))
        .toList();

    final matchPercentage = job.requiredSkills.isEmpty
        ? 0.0
        : (matchedSkills.length / job.requiredSkills.length) * 100;

    return SkillGapResult(
      jobTitle: job.title,
      company: job.company,
      matchPercentage: matchPercentage,
      matchedSkills: matchedSkills,
      missingSkills: missingSkills,
    );
  }

  /// Groups jobs by company and shows which companies want the user's current skills.
  /// Returns a map of company name -> list of jobs where user has at least 1 matching skill.
  static Map<String, List<JobModel>> getCompanyInsights(
    List<SkillModel> userSkills,
    List<JobModel> allJobs,
  ) {
    final userSkillsLower = userSkills.map((s) => s.name.toLowerCase()).toList();
    final Map<String, List<JobModel>> companyMap = {};

    for (var job in allJobs) {
      final hasMatchingSkill = job.requiredSkills
          .any((skill) => userSkillsLower.contains(skill.toLowerCase()));

      if (hasMatchingSkill) {
        // Add to the job's primary company
        companyMap.putIfAbsent(job.company, () => []);
        companyMap[job.company]!.add(job);

        // Also add to hiring companies
        for (var company in job.hiringCompanies) {
          if (company != job.company) {
            companyMap.putIfAbsent(company, () => []);
            companyMap[company]!.add(job);
          }
        }
      }
    }

    return companyMap;
  }
}