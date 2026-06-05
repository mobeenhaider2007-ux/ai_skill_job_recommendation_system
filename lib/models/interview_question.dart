class InterviewQuestion {
  final String question;
  final String difficulty;
  final String category;
  final List<String> keyPoints;

  InterviewQuestion({
    required this.question,
    required this.difficulty,
    required this.category,
    required this.keyPoints,
  });

  /// Generate interview questions based on missing skills
  static List<InterviewQuestion> generateQuestionsForSkill(String skillName) {
    final questions = _skillQuestions();
    return questions[skillName.toLowerCase()] ?? _getDefaultQuestions(skillName);
  }

  static Map<String, List<InterviewQuestion>> _skillQuestions() {
    return {
      'flutter': [
        InterviewQuestion(
          question: 'What is the difference between StatelessWidget and StatefulWidget in Flutter?',
          difficulty: 'Beginner',
          category: 'Flutter Basics',
          keyPoints: [
            'StatelessWidget: Immutable, no internal state',
            'StatefulWidget: Mutable, has internal state',
            'Use StatelessWidget for static content',
            'Use StatefulWidget when UI needs to change dynamically',
          ],
        ),
        InterviewQuestion(
          question: 'Explain the Flutter widget tree and how it works.',
          difficulty: 'Intermediate',
          category: 'Flutter Architecture',
          keyPoints: [
            'Widget tree represents UI hierarchy',
            'Parent-child relationships',
            'BuildContext provides location in tree',
            'Efficient rebuilding with keys',
          ],
        ),
        InterviewQuestion(
          question: 'How do you manage state in Flutter? Compare different approaches.',
          difficulty: 'Advanced',
          category: 'State Management',
          keyPoints: [
            'setState for simple local state',
            'Provider for dependency injection',
            'GetX for reactive state management',
            'Riverpod for compile-safe state',
            'BLoC for complex business logic',
          ],
        ),
        InterviewQuestion(
          question: 'What are keys in Flutter and when should you use them?',
          difficulty: 'Intermediate',
          category: 'Flutter Optimization',
          keyPoints: [
            'Keys preserve state during widget tree changes',
            'ValueKey for unique values',
            'ObjectKey for object identity',
            'GlobalKey for accessing widget state',
          ],
        ),
      ],
      'react native': [
        InterviewQuestion(
          question: 'What is the difference between React and React Native?',
          difficulty: 'Beginner',
          category: 'React Native Basics',
          keyPoints: [
            'React: Web library using HTML/CSS',
            'React Native: Mobile framework using native components',
            'Both use JSX and component-based architecture',
            'React Native compiles to native code',
          ],
        ),
        InterviewQuestion(
          question: 'Explain the React Native bridge and how it works.',
          difficulty: 'Advanced',
          category: 'React Native Architecture',
          keyPoints: [
            'Bridge connects JavaScript and native code',
            'Asynchronous communication',
            'JSON serialization for data transfer',
            'Performance considerations',
          ],
        ),
        InterviewQuestion(
          question: 'How do you handle navigation in React Native?',
          difficulty: 'Intermediate',
          category: 'Navigation',
          keyPoints: [
            'React Navigation library',
            'Stack Navigator for screen stacks',
            'Tab Navigator for bottom tabs',
            'Drawer Navigator for side menus',
          ],
        ),
      ],
      'python': [
        InterviewQuestion(
          question: 'What are Python decorators and how do they work?',
          difficulty: 'Intermediate',
          category: 'Python Advanced',
          keyPoints: [
            'Functions that modify other functions',
            'Use @ syntax',
            'Common for logging, authentication',
            'Can accept arguments',
          ],
        ),
        InterviewQuestion(
          question: 'Explain the difference between list and tuple in Python.',
          difficulty: 'Beginner',
          category: 'Python Basics',
          keyPoints: [
            'List: Mutable, use []',
            'Tuple: Immutable, use ()',
            'Tuples are faster',
            'Use tuples for fixed data',
          ],
        ),
        InterviewQuestion(
          question: 'What is the Global Interpreter Lock (GIL) in Python?',
          difficulty: 'Advanced',
          category: 'Python Internals',
          keyPoints: [
            'Mutex that protects Python objects',
            'Only one thread executes at a time',
            'Affects multi-threaded performance',
            'Use multiprocessing for CPU-bound tasks',
          ],
        ),
      ],
      'firebase': [
        InterviewQuestion(
          question: 'What is the difference between Firestore and Realtime Database?',
          difficulty: 'Intermediate',
          category: 'Firebase Databases',
          keyPoints: [
            'Firestore: Document-based, better queries',
            'Realtime: JSON tree, simpler structure',
            'Firestore has offline support',
            'Realtime has lower latency',
          ],
        ),
        InterviewQuestion(
          question: 'How do you secure Firebase data with security rules?',
          difficulty: 'Advanced',
          category: 'Firebase Security',
          keyPoints: [
            'Rules control read/write access',
            'Use auth.uid for user-specific data',
            'Validate data structure',
            'Test rules before deployment',
          ],
        ),
      ],
      'git': [
        InterviewQuestion(
          question: 'What is the difference between git merge and git rebase?',
          difficulty: 'Intermediate',
          category: 'Git Workflow',
          keyPoints: [
            'Merge: Creates merge commit, preserves history',
            'Rebase: Rewrites history, linear timeline',
            'Use merge for public branches',
            'Use rebase for local cleanup',
          ],
        ),
        InterviewQuestion(
          question: 'How do you resolve merge conflicts in Git?',
          difficulty: 'Beginner',
          category: 'Git Basics',
          keyPoints: [
            'Identify conflicting files',
            'Edit files to resolve conflicts',
            'Remove conflict markers',
            'Stage and commit resolved files',
          ],
        ),
      ],
      'api integration': [
        InterviewQuestion(
          question: 'What are the main HTTP methods and when do you use each?',
          difficulty: 'Beginner',
          category: 'REST API Basics',
          keyPoints: [
            'GET: Retrieve data',
            'POST: Create new resource',
            'PUT: Update entire resource',
            'PATCH: Partial update',
            'DELETE: Remove resource',
          ],
        ),
        InterviewQuestion(
          question: 'Explain JWT authentication and how it works.',
          difficulty: 'Advanced',
          category: 'API Security',
          keyPoints: [
            'JSON Web Token for stateless auth',
            'Three parts: header, payload, signature',
            'Stored in localStorage or cookies',
            'Sent in Authorization header',
          ],
        ),
      ],
    };
  }

  static List<InterviewQuestion> _getDefaultQuestions(String skillName) {
    return [
      InterviewQuestion(
        question: 'What are the key concepts in $skillName?',
        difficulty: 'Beginner',
        category: '$skillName Fundamentals',
        keyPoints: [
          'Understand core principles',
          'Know basic syntax and structure',
          'Practice with simple examples',
        ],
      ),
      InterviewQuestion(
        question: 'How would you implement a real-world project using $skillName?',
        difficulty: 'Intermediate',
        category: '$skillName Application',
        keyPoints: [
          'Plan project architecture',
          'Follow best practices',
          'Consider scalability',
          'Implement error handling',
        ],
      ),
      InterviewQuestion(
        question: 'What are the advanced features and optimization techniques in $skillName?',
        difficulty: 'Advanced',
        category: '$skillName Advanced',
        keyPoints: [
          'Performance optimization',
          'Advanced patterns',
          'Production considerations',
          'Debugging and testing',
        ],
      ),
    ];
  }
}
