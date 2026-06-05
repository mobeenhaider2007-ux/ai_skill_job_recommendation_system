import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Controller for Learning Roadmap with Static Data
/// No API calls, no dynamic logic - just reliable static roadmap data
class RoadmapController extends GetxController {
  final _storage = GetStorage();

  // Observable state for completed steps
  var completedSteps = <String, List<bool>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _loadCompletedSteps();
  }

  /// Load completed steps from storage
  void _loadCompletedSteps() {
    final saved = _storage.read<Map>('completedRoadmapSteps');
    if (saved != null) {
      completedSteps.value = Map<String, List<bool>>.from(
        saved.map((key, value) => MapEntry(
          key.toString(),
          List<bool>.from(value as List),
        )),
      );
    }
  }

  /// Save completed steps to storage
  void _saveCompletedSteps() {
    _storage.write('completedRoadmapSteps', completedSteps);
  }

  /// Toggle step completion
  void toggleStepCompletion(String skillName, int stepIndex) {
    final key = skillName.toLowerCase();
    if (!completedSteps.containsKey(key)) {
      completedSteps[key] = List.filled(10, false); // Max 10 steps per skill
    }
    completedSteps[key]![stepIndex] = !completedSteps[key]![stepIndex];
    _saveCompletedSteps();
  }

  /// Check if step is completed
  bool isStepCompleted(String skillName, int stepIndex) {
    final key = skillName.toLowerCase();
    if (!completedSteps.containsKey(key)) return false;
    if (stepIndex >= completedSteps[key]!.length) return false;
    return completedSteps[key]![stepIndex];
  }

  /// Get completion percentage for a skill
  int getSkillProgress(String skillName, int totalSteps) {
    final key = skillName.toLowerCase();
    if (!completedSteps.containsKey(key)) return 0;
    
    final completed = completedSteps[key]!.take(totalSteps).where((c) => c).length;
    return ((completed / totalSteps) * 100).round();
  }

  // ═══════════════════════════════════════════════════════════════════
  // STATIC ROADMAP DATA
  // ═══════════════════════════════════════════════════════════════════

  /// Get all available roadmaps (static data)
  static final List<Map<String, dynamic>> allRoadmaps = [
    {
      'skillName': 'Flutter',
      'icon': '🎨',
      'estimatedTime': '3-4 months',
      'difficulty': 'Intermediate',
      'description': 'Build beautiful cross-platform apps',
      'phases': [
        {
          'phaseTitle': '1. Master Dart & Flutter Basics',
          'description': 'Learn Dart language fundamentals and Flutter widgets',
          'duration': '4-6 weeks',
          'steps': [
            'Install Flutter SDK and setup development environment',
            'Learn Dart syntax: variables, functions, classes, async/await',
            'Master StatelessWidget and StatefulWidget',
            'Understand Flutter widget tree and build method',
            'Practice with basic widgets: Container, Row, Column, Stack',
            'Learn navigation and routing',
            'Build 3 simple apps (Calculator, Todo List, Weather App)',
          ],
        },
        {
          'phaseTitle': '2. State Management & APIs',
          'description': 'Master state management and API integration',
          'duration': '6-8 weeks',
          'steps': [
            'Learn GetX state management (or Provider/Riverpod)',
            'Understand reactive programming with Obx and GetBuilder',
            'Master HTTP requests with dio or http package',
            'Parse JSON data and create model classes',
            'Implement CRUD operations with REST APIs',
            'Add error handling and loading states',
            'Build a full-featured app with API integration',
          ],
        },
        {
          'phaseTitle': '3. Advanced Topics & Deployment',
          'description': 'Master advanced concepts and publish apps',
          'duration': '2-4 weeks',
          'steps': [
            'Learn Firebase integration (Auth, Firestore, Storage)',
            'Implement local storage with GetStorage or Hive',
            'Master animations and custom painters',
            'Optimize app performance and reduce build size',
            'Setup CI/CD with GitHub Actions',
            'Publish app to Google Play Store',
            'Publish app to Apple App Store',
          ],
        },
      ],
    },
    {
      'skillName': 'Python',
      'icon': '🐍',
      'estimatedTime': '2-3 months',
      'difficulty': 'Beginner',
      'description': 'Versatile language for web, data, and AI',
      'phases': [
        {
          'phaseTitle': '1. Python Fundamentals',
          'description': 'Learn syntax, data structures, and OOP',
          'duration': '3-4 weeks',
          'steps': [
            'Install Python and setup virtual environments',
            'Learn variables, data types, and operators',
            'Master control flow: if/else, loops, functions',
            'Understand lists, tuples, dictionaries, and sets',
            'Learn Object-Oriented Programming (classes, inheritance)',
            'Practice with file I/O and exception handling',
            'Build 5 beginner projects (games, calculators, scripts)',
          ],
        },
        {
          'phaseTitle': '2. Web Development with Django/Flask',
          'description': 'Build web applications and REST APIs',
          'duration': '4-6 weeks',
          'steps': [
            'Learn Flask basics: routes, templates, forms',
            'Master Django: models, views, templates, admin',
            'Understand ORM and database migrations',
            'Build REST APIs with Django REST Framework',
            'Implement authentication and authorization',
            'Deploy web app to Heroku or AWS',
            'Build a full-stack project (Blog, E-commerce, Social App)',
          ],
        },
        {
          'phaseTitle': '3. Data Science or Automation',
          'description': 'Specialize in data analysis or automation',
          'duration': '3-4 weeks',
          'steps': [
            'Learn NumPy for numerical computing',
            'Master Pandas for data manipulation',
            'Visualize data with Matplotlib and Seaborn',
            'Automate tasks with Selenium and BeautifulSoup',
            'Build data analysis projects',
            'Create automation scripts for daily tasks',
            'Explore machine learning with scikit-learn',
          ],
        },
      ],
    },
    {
      'skillName': 'React Native',
      'icon': '⚛️',
      'estimatedTime': '3-4 months',
      'difficulty': 'Intermediate',
      'description': 'Build mobile apps with JavaScript',
      'phases': [
        {
          'phaseTitle': '1. JavaScript & React Fundamentals',
          'description': 'Master ES6+, React hooks, and components',
          'duration': '4-6 weeks',
          'steps': [
            'Learn ES6+ features: arrow functions, destructuring, spread',
            'Master React hooks: useState, useEffect, useContext',
            'Understand component lifecycle and props',
            'Learn JSX syntax and conditional rendering',
            'Practice with React projects (Todo, Weather, Portfolio)',
            'Master React Router for navigation',
            'Build 3 React web apps',
          ],
        },
        {
          'phaseTitle': '2. React Native Development',
          'description': 'Build mobile apps with React Native',
          'duration': '6-8 weeks',
          'steps': [
            'Setup React Native development environment',
            'Learn React Native core components (View, Text, Image)',
            'Master React Navigation for mobile',
            'Implement forms and user input',
            'Integrate REST APIs with fetch or axios',
            'Add native features (Camera, Location, Notifications)',
            'Build 2 full mobile apps',
          ],
        },
        {
          'phaseTitle': '3. Production & Deployment',
          'description': 'Optimize and deploy mobile apps',
          'duration': '2-4 weeks',
          'steps': [
            'Optimize app performance and bundle size',
            'Setup app icons and splash screens',
            'Configure Android build settings',
            'Configure iOS build settings',
            'Test on real devices',
            'Deploy to Google Play Store',
            'Deploy to Apple App Store',
          ],
        },
      ],
    },
    {
      'skillName': 'Firebase',
      'icon': '🔥',
      'estimatedTime': '1-2 months',
      'difficulty': 'Beginner',
      'description': 'Backend-as-a-Service for rapid development',
      'phases': [
        {
          'phaseTitle': '1. Firebase Basics',
          'description': 'Setup, Authentication, and Firestore',
          'duration': '2-3 weeks',
          'steps': [
            'Create Firebase project and setup SDK',
            'Implement Email/Password authentication',
            'Add Google Sign-In and other providers',
            'Learn Firestore database structure',
            'Perform CRUD operations in Firestore',
            'Implement real-time listeners',
            'Build a chat app with Firebase',
          ],
        },
        {
          'phaseTitle': '2. Advanced Firebase Features',
          'description': 'Cloud Functions, Storage, and Analytics',
          'duration': '2-3 weeks',
          'steps': [
            'Upload and download files with Firebase Storage',
            'Write Cloud Functions for backend logic',
            'Setup Firebase Cloud Messaging (FCM)',
            'Implement Firebase Analytics',
            'Add Crashlytics for error tracking',
            'Setup Remote Config for feature flags',
            'Build a production-ready app',
          ],
        },
        {
          'phaseTitle': '3. Security & Best Practices',
          'description': 'Secure your Firebase app',
          'duration': '1-2 weeks',
          'steps': [
            'Write Firestore security rules',
            'Write Storage security rules',
            'Implement rate limiting',
            'Setup Firebase App Check',
            'Monitor usage and costs',
            'Optimize Firestore queries',
            'Deploy with CI/CD',
          ],
        },
      ],
    },
    {
      'skillName': 'Git',
      'icon': '📦',
      'estimatedTime': '2-4 weeks',
      'difficulty': 'Beginner',
      'description': 'Version control for collaborative development',
      'phases': [
        {
          'phaseTitle': '1. Git Fundamentals',
          'description': 'Basic commands and workflow',
          'duration': '1 week',
          'steps': [
            'Install Git and configure user settings',
            'Learn git init, add, commit, status, log',
            'Understand staging area and commits',
            'Master branching: create, switch, merge',
            'Resolve merge conflicts',
            'Practice with local repositories',
            'Build a project with proper commit history',
          ],
        },
        {
          'phaseTitle': '2. GitHub & Collaboration',
          'description': 'Remote repositories and team workflow',
          'duration': '1 week',
          'steps': [
            'Create GitHub account and repositories',
            'Learn git clone, push, pull, fetch',
            'Understand remote branches',
            'Create and review Pull Requests',
            'Practice code reviews',
            'Contribute to open source projects',
            'Setup GitHub Actions for CI/CD',
          ],
        },
        {
          'phaseTitle': '3. Advanced Git',
          'description': 'Rebasing, cherry-picking, and workflows',
          'duration': '1-2 weeks',
          'steps': [
            'Master git rebase for clean history',
            'Learn git cherry-pick for selective commits',
            'Understand git stash for temporary changes',
            'Use git bisect for debugging',
            'Setup Git hooks for automation',
            'Learn GitFlow or GitHub Flow',
            'Become a Git power user',
          ],
        },
      ],
    },
    {
      'skillName': 'API Integration',
      'icon': '🔌',
      'estimatedTime': '1-2 months',
      'difficulty': 'Intermediate',
      'description': 'Connect apps with external services',
      'phases': [
        {
          'phaseTitle': '1. REST API Basics',
          'description': 'HTTP methods, status codes, and JSON',
          'duration': '2-3 weeks',
          'steps': [
            'Understand HTTP protocol and methods (GET, POST, PUT, DELETE)',
            'Learn about status codes (200, 404, 500, etc.)',
            'Master JSON format and parsing',
            'Use Postman to test APIs',
            'Make API calls in your programming language',
            'Handle errors and timeouts',
            'Build a weather app using public APIs',
          ],
        },
        {
          'phaseTitle': '2. Authentication & Security',
          'description': 'OAuth, JWT, and API security',
          'duration': '2-3 weeks',
          'steps': [
            'Understand API keys and authentication',
            'Learn OAuth 2.0 flow',
            'Implement JWT authentication',
            'Store tokens securely',
            'Handle token refresh',
            'Implement rate limiting',
            'Build a secure API client',
          ],
        },
        {
          'phaseTitle': '3. Advanced Integration',
          'description': 'GraphQL, WebSockets, and optimization',
          'duration': '2-3 weeks',
          'steps': [
            'Learn GraphQL basics and queries',
            'Implement real-time updates with WebSockets',
            'Add caching for better performance',
            'Handle pagination and infinite scroll',
            'Implement retry logic and exponential backoff',
            'Monitor API usage and errors',
            'Build a production-ready API integration',
          ],
        },
      ],
    },
    {
      'skillName': 'Node.js',
      'icon': '🟢',
      'estimatedTime': '2-3 months',
      'difficulty': 'Intermediate',
      'description': 'JavaScript runtime for backend development',
      'phases': [
        {
          'phaseTitle': '1. Node.js Fundamentals',
          'description': 'Core modules and async programming',
          'duration': '3-4 weeks',
          'steps': [
            'Install Node.js and npm',
            'Learn Node.js core modules (fs, path, http)',
            'Understand event loop and async/await',
            'Master callbacks, promises, and async patterns',
            'Work with streams and buffers',
            'Build CLI tools with Node.js',
            'Create a simple HTTP server',
          ],
        },
        {
          'phaseTitle': '2. Express.js & REST APIs',
          'description': 'Build web servers and APIs',
          'duration': '4-6 weeks',
          'steps': [
            'Learn Express.js basics: routes, middleware',
            'Implement CRUD operations',
            'Connect to MongoDB with Mongoose',
            'Add authentication with JWT',
            'Implement file uploads',
            'Add validation and error handling',
            'Build a full REST API',
          ],
        },
        {
          'phaseTitle': '3. Production & Deployment',
          'description': 'Deploy and scale Node.js apps',
          'duration': '2-3 weeks',
          'steps': [
            'Setup environment variables',
            'Implement logging with Winston',
            'Add testing with Jest',
            'Setup PM2 for process management',
            'Deploy to Heroku or AWS',
            'Setup CI/CD pipeline',
            'Monitor production apps',
          ],
        },
      ],
    },
    {
      'skillName': 'Docker',
      'icon': '🐳',
      'estimatedTime': '1-2 months',
      'difficulty': 'Intermediate',
      'description': 'Containerization for consistent deployments',
      'phases': [
        {
          'phaseTitle': '1. Docker Basics',
          'description': 'Containers, images, and Dockerfile',
          'duration': '2-3 weeks',
          'steps': [
            'Install Docker Desktop',
            'Understand containers vs virtual machines',
            'Learn docker run, ps, stop, rm commands',
            'Pull images from Docker Hub',
            'Create your first Dockerfile',
            'Build and tag Docker images',
            'Run containerized applications',
          ],
        },
        {
          'phaseTitle': '2. Docker Compose & Networking',
          'description': 'Multi-container applications',
          'duration': '2-3 weeks',
          'steps': [
            'Learn Docker Compose syntax',
            'Define multi-container applications',
            'Understand Docker networks',
            'Share data with volumes',
            'Setup environment variables',
            'Orchestrate microservices',
            'Build a full-stack app with Docker Compose',
          ],
        },
        {
          'phaseTitle': '3. Production & Best Practices',
          'description': 'Optimize and deploy containers',
          'duration': '1-2 weeks',
          'steps': [
            'Optimize Docker images (multi-stage builds)',
            'Implement health checks',
            'Setup logging and monitoring',
            'Use Docker secrets for sensitive data',
            'Deploy to cloud (AWS ECS, Google Cloud Run)',
            'Setup CI/CD with Docker',
            'Learn Kubernetes basics',
          ],
        },
      ],
    },
  ];

  /// Get roadmap by skill name
  static Map<String, dynamic>? getRoadmapBySkill(String skillName) {
    try {
      return allRoadmaps.firstWhere(
        (roadmap) => roadmap['skillName'].toString().toLowerCase() == 
                     skillName.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  /// Get all skill names
  static List<String> getAllSkillNames() {
    return allRoadmaps.map((r) => r['skillName'].toString()).toList();
  }
}
