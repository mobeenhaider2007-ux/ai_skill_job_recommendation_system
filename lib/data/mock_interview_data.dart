/// Mock Interview Questions Data
/// Static data for AI Interview Preparation - No API calls required
class MockInterviewData {
  static final List<Map<String, String>> interviewQuestions = [
    // ═══════════════════════════════════════════════════════════════
    // FLUTTER QUESTIONS
    // ═══════════════════════════════════════════════════════════════
    {
      'question': 'What is the difference between StatelessWidget and StatefulWidget in Flutter?',
      'answer': 'StatelessWidget is immutable and doesn\'t maintain any state. It\'s rebuilt only when its parent changes. StatefulWidget, on the other hand, maintains mutable state that can change over time. It has a State object that persists across rebuilds. Use StatelessWidget for static content and StatefulWidget when you need to update the UI based on user interactions or data changes.',
      'category': 'Flutter',
      'difficulty': 'Beginner',
    },
    {
      'question': 'Explain the Flutter widget tree and how the build method works.',
      'answer': 'Flutter uses a widget tree where each widget is a node. The build() method is called whenever the widget needs to be rendered. It returns a widget that describes how to display the widget in terms of other, lower-level widgets. Flutter\'s framework walks the tree, calling build() methods to create a complete description of the UI. The framework is smart enough to only rebuild widgets that have changed, making it efficient.',
      'category': 'Flutter',
      'difficulty': 'Intermediate',
    },
    {
      'question': 'What is GetX and why would you use it over Provider or Riverpod?',
      'answer': 'GetX is a lightweight state management solution for Flutter that combines state management, dependency injection, and route management. Advantages: 1) Less boilerplate code, 2) Reactive programming with .obs variables, 3) Built-in dependency injection with Get.put() and Get.find(), 4) Simple navigation with Get.to(), 5) Better performance with minimal rebuilds. However, Provider/Riverpod offer better testability and are officially recommended by the Flutter team.',
      'category': 'Flutter',
      'difficulty': 'Intermediate',
    },
    {
      'question': 'How do you handle asynchronous operations in Flutter?',
      'answer': 'Flutter uses Dart\'s async/await pattern with Future and Stream. For single async operations, use Future with async/await. For continuous data streams, use Stream with StreamBuilder. Example: Future<Data> fetchData() async { return await api.getData(); }. Always handle errors with try-catch blocks and show loading states using FutureBuilder or custom loading indicators. For state management, use .obs with GetX or StateNotifier with Riverpod.',
      'category': 'Flutter',
      'difficulty': 'Intermediate',
    },
    {
      'question': 'What are keys in Flutter and when should you use them?',
      'answer': 'Keys are identifiers for widgets, elements, and semantic nodes. Use keys when you need to preserve state across widget tree changes, especially in lists. Types: 1) ValueKey - for widgets with unique values, 2) ObjectKey - for complex objects, 3) UniqueKey - generates unique keys, 4) GlobalKey - access widget state from anywhere. Example: ListView items should have keys to maintain scroll position and state when items are reordered or removed.',
      'category': 'Flutter',
      'difficulty': 'Advanced',
    },
    {
      'question': 'Explain Flutter\'s rendering pipeline and how to optimize performance.',
      'answer': 'Flutter\'s rendering has 3 trees: Widget tree (configuration), Element tree (lifecycle), and RenderObject tree (layout/paint). Optimization tips: 1) Use const constructors for immutable widgets, 2) Avoid rebuilding entire trees - use specific state management, 3) Use ListView.builder for long lists, 4) Implement shouldRebuild in custom widgets, 5) Use RepaintBoundary for expensive widgets, 6) Profile with Flutter DevTools, 7) Minimize widget depth, 8) Cache expensive computations.',
      'category': 'Flutter',
      'difficulty': 'Advanced',
    },

    // ═══════════════════════════════════════════════════════════════
    // REACT NATIVE QUESTIONS
    // ═══════════════════════════════════════════════════════════════
    {
      'question': 'What is the difference between React and React Native?',
      'answer': 'React is a JavaScript library for building web UIs using HTML/CSS. React Native is a framework for building native mobile apps using React. Key differences: 1) React uses DOM, React Native uses native components, 2) React uses HTML tags (div, span), React Native uses View, Text, 3) React uses CSS, React Native uses StyleSheet, 4) React Native compiles to native code for iOS/Android, 5) React Native has access to native APIs like Camera, GPS. Both share the same component lifecycle and state management patterns.',
      'category': 'React Native',
      'difficulty': 'Beginner',
    },
    {
      'question': 'Explain React hooks and give examples of useState and useEffect.',
      'answer': 'Hooks are functions that let you use state and lifecycle features in functional components. useState: const [count, setCount] = useState(0); - manages component state. useEffect: useEffect(() => { fetchData(); }, [dependency]); - handles side effects like API calls, subscriptions. useEffect runs after render. Empty dependency array [] runs once on mount. Dependencies trigger re-runs when they change. Always cleanup in useEffect return function to prevent memory leaks.',
      'category': 'React Native',
      'difficulty': 'Intermediate',
    },
    {
      'question': 'How do you handle navigation in React Native?',
      'answer': 'Use React Navigation library. Install: npm install @react-navigation/native. Types: 1) Stack Navigator - push/pop screens, 2) Tab Navigator - bottom tabs, 3) Drawer Navigator - side menu. Example: const Stack = createStackNavigator(); navigation.navigate(\'Screen\', {params}). Pass data via route.params. Use navigation.goBack() to return. For deep linking, configure linking prop. Always wrap app in NavigationContainer. Use useNavigation() hook in nested components.',
      'category': 'React Native',
      'difficulty': 'Intermediate',
    },
    {
      'question': 'What is the Virtual DOM and how does React Native use it?',
      'answer': 'Virtual DOM is a lightweight copy of the actual DOM. React creates a virtual representation of the UI in memory. When state changes, React: 1) Creates new Virtual DOM, 2) Compares with previous version (diffing), 3) Calculates minimal changes needed, 4) Updates only changed parts (reconciliation). React Native uses a similar concept but updates native components instead of DOM. This makes updates efficient. The bridge communicates between JavaScript and native threads asynchronously.',
      'category': 'React Native',
      'difficulty': 'Advanced',
    },
    {
      'question': 'How do you optimize React Native app performance?',
      'answer': 'Performance optimization strategies: 1) Use FlatList/SectionList instead of ScrollView for long lists, 2) Implement shouldComponentUpdate or React.memo, 3) Use useCallback and useMemo to prevent unnecessary re-renders, 4) Enable Hermes engine for faster startup, 5) Optimize images (use proper sizes, cache), 6) Avoid inline functions in render, 7) Use InteractionManager for heavy tasks, 8) Profile with React DevTools and Flipper, 9) Lazy load components, 10) Minimize bridge communication.',
      'category': 'React Native',
      'difficulty': 'Advanced',
    },

    // ═══════════════════════════════════════════════════════════════
    // PYTHON QUESTIONS
    // ═══════════════════════════════════════════════════════════════
    {
      'question': 'What are Python decorators and how do you use them?',
      'answer': 'Decorators are functions that modify the behavior of other functions. Syntax: @decorator_name. Example: @login_required def view(): pass. Common uses: 1) @staticmethod, @classmethod for class methods, 2) @property for getters/setters, 3) Custom decorators for logging, timing, authentication. Implementation: def decorator(func): def wrapper(*args, **kwargs): # before code; result = func(*args, **kwargs); # after code; return result; return wrapper. Decorators enable clean, reusable code patterns.',
      'category': 'Python',
      'difficulty': 'Intermediate',
    },
    {
      'question': 'Explain the difference between lists and tuples in Python.',
      'answer': 'Lists are mutable (can be changed), tuples are immutable (cannot be changed). Lists use [], tuples use (). Lists: my_list = [1, 2, 3]; my_list.append(4). Tuples: my_tuple = (1, 2, 3); cannot modify. Use lists for collections that change, tuples for fixed data. Tuples are faster and use less memory. Tuples can be dictionary keys, lists cannot. Tuples are safer for data that shouldn\'t change. Both support indexing, slicing, and iteration.',
      'category': 'Python',
      'difficulty': 'Beginner',
    },
    {
      'question': 'What is Django ORM and how do you query databases?',
      'answer': 'Django ORM (Object-Relational Mapping) lets you interact with databases using Python objects instead of SQL. Models define database tables. Queries: 1) Get all: Model.objects.all(), 2) Filter: Model.objects.filter(field=value), 3) Get one: Model.objects.get(id=1), 4) Create: Model.objects.create(field=value), 5) Update: obj.field = value; obj.save(), 6) Delete: obj.delete(). Use Q objects for complex queries. Prefetch related data with select_related() and prefetch_related() to avoid N+1 queries.',
      'category': 'Python',
      'difficulty': 'Intermediate',
    },
    {
      'question': 'How do you handle exceptions in Python?',
      'answer': 'Use try-except blocks. Syntax: try: risky_code() except SpecificError as e: handle_error(e) except Exception as e: handle_general(e) else: runs_if_no_error() finally: always_runs(). Best practices: 1) Catch specific exceptions first, 2) Don\'t use bare except:, 3) Log errors properly, 4) Re-raise when needed with raise, 5) Use custom exceptions for domain logic, 6) Clean up resources in finally or use context managers (with statement). Example: with open(\'file\') as f: data = f.read() - automatically closes file.',
      'category': 'Python',
      'difficulty': 'Intermediate',
    },

    // ═══════════════════════════════════════════════════════════════
    // FIREBASE QUESTIONS
    // ═══════════════════════════════════════════════════════════════
    {
      'question': 'What is Firestore and how is it different from Realtime Database?',
      'answer': 'Both are NoSQL cloud databases. Firestore: 1) Document-based (collections/documents), 2) Better querying (compound queries, indexing), 3) Automatic scaling, 4) Offline support, 5) Better for complex data. Realtime Database: 1) JSON tree structure, 2) Simple queries only, 3) Manual scaling, 4) Real-time sync, 5) Better for simple data. Firestore is newer and recommended for new projects. Use Firestore for: complex queries, large datasets, structured data. Use Realtime DB for: simple data, low latency requirements.',
      'category': 'Firebase',
      'difficulty': 'Intermediate',
    },
    {
      'question': 'How do you implement Firebase Authentication in a mobile app?',
      'answer': 'Steps: 1) Add Firebase to project (google-services.json/GoogleService-Info.plist), 2) Enable auth methods in Firebase Console, 3) Implement sign-in: FirebaseAuth.instance.signInWithEmailAndPassword(email, password), 4) Handle auth state: FirebaseAuth.instance.authStateChanges().listen(), 5) Sign out: FirebaseAuth.instance.signOut(). Providers: Email/Password, Google, Facebook, Phone, Anonymous. Use FirebaseAuth.instance.currentUser to get logged-in user. Implement password reset with sendPasswordResetEmail(). Always validate input and handle errors.',
      'category': 'Firebase',
      'difficulty': 'Intermediate',
    },
    {
      'question': 'Explain Firestore security rules and best practices.',
      'answer': 'Security rules control access to Firestore data. Syntax: match /collection/{document} { allow read, write: if condition; }. Best practices: 1) Never use allow read, write: if true in production, 2) Validate data types and required fields, 3) Check authentication: request.auth != null, 4) Verify ownership: request.auth.uid == resource.data.userId, 5) Use functions for reusable logic, 6) Test rules in Firebase Console, 7) Implement field-level security, 8) Rate limit with request.time, 9) Validate data size. Example: allow write: if request.resource.data.keys().hasAll([\'name\', \'email\']);',
      'category': 'Firebase',
      'difficulty': 'Advanced',
    },

    // ═══════════════════════════════════════════════════════════════
    // GIT & VERSION CONTROL
    // ═══════════════════════════════════════════════════════════════
    {
      'question': 'What is the difference between git merge and git rebase?',
      'answer': 'Merge: Combines branches by creating a merge commit. Preserves complete history. Command: git merge feature-branch. Creates a merge commit with two parents. History shows when branches diverged and merged. Rebase: Moves commits to a new base. Rewrites history for linear timeline. Command: git rebase main. Replays commits on top of target branch. Cleaner history but changes commit hashes. Use merge for: public branches, preserving history. Use rebase for: local branches, clean history. Never rebase public/shared branches!',
      'category': 'Git',
      'difficulty': 'Intermediate',
    },
    {
      'question': 'How do you resolve merge conflicts in Git?',
      'answer': 'Steps: 1) Git shows conflict markers: <<<<<<< HEAD (your changes) ======= (their changes) >>>>>>>. 2) Open conflicted files, 3) Choose which changes to keep or combine both, 4) Remove conflict markers, 5) git add <file> to mark as resolved, 6) git commit to complete merge. Tools: Use git mergetool or IDE merge tools. Prevention: 1) Pull frequently, 2) Communicate with team, 3) Keep branches short-lived, 4) Use feature flags. To abort: git merge --abort or git rebase --abort.',
      'category': 'Git',
      'difficulty': 'Intermediate',
    },

    // ═══════════════════════════════════════════════════════════════
    // API INTEGRATION
    // ═══════════════════════════════════════════════════════════════
    {
      'question': 'What is REST API and what are the main HTTP methods?',
      'answer': 'REST (Representational State Transfer) is an architectural style for APIs. HTTP Methods: 1) GET - Retrieve data (idempotent, safe), 2) POST - Create new resource, 3) PUT - Update entire resource (idempotent), 4) PATCH - Partial update, 5) DELETE - Remove resource (idempotent). Status codes: 200 OK, 201 Created, 400 Bad Request, 401 Unauthorized, 403 Forbidden, 404 Not Found, 500 Server Error. REST principles: Stateless, Client-Server, Cacheable, Uniform Interface, Layered System.',
      'category': 'API Integration',
      'difficulty': 'Beginner',
    },
    {
      'question': 'How do you handle authentication in API requests?',
      'answer': 'Common methods: 1) API Keys - Simple, sent in headers: Authorization: Bearer <key>, 2) JWT (JSON Web Tokens) - Stateless, contains user info, expires, 3) OAuth 2.0 - Third-party auth (Google, Facebook), uses access/refresh tokens, 4) Session-based - Server stores session, client sends session ID. Best practices: 1) Use HTTPS always, 2) Store tokens securely (not in localStorage for web), 3) Implement token refresh, 4) Handle 401 errors globally, 5) Add timeout and retry logic, 6) Never expose secrets in client code.',
      'category': 'API Integration',
      'difficulty': 'Intermediate',
    },
    {
      'question': 'What is CORS and how do you handle CORS errors?',
      'answer': 'CORS (Cross-Origin Resource Sharing) is a security feature that restricts web pages from making requests to different domains. Browser blocks requests if server doesn\'t allow it. Solutions: 1) Server-side: Add CORS headers (Access-Control-Allow-Origin: *), 2) Use proxy server in development, 3) Configure backend to allow your domain, 4) For development: use browser extensions (not for production!), 5) Use JSONP for GET requests (legacy). In production, backend must set proper CORS headers. Mobile apps don\'t have CORS restrictions.',
      'category': 'API Integration',
      'difficulty': 'Intermediate',
    },

    // ═══════════════════════════════════════════════════════════════
    // GENERAL SOFTWARE ENGINEERING
    // ═══════════════════════════════════════════════════════════════
    {
      'question': 'Explain the SOLID principles in software development.',
      'answer': 'SOLID principles for maintainable code: 1) Single Responsibility - Class has one reason to change, 2) Open/Closed - Open for extension, closed for modification, 3) Liskov Substitution - Subtypes must be substitutable for base types, 4) Interface Segregation - Many specific interfaces better than one general, 5) Dependency Inversion - Depend on abstractions, not concretions. Benefits: Better testability, easier maintenance, reduced coupling, increased cohesion. Apply in: class design, module structure, API design.',
      'category': 'Software Engineering',
      'difficulty': 'Advanced',
    },
    {
      'question': 'What is the difference between SQL and NoSQL databases?',
      'answer': 'SQL (Relational): 1) Structured schema, tables with rows/columns, 2) ACID transactions, 3) Relationships with foreign keys, 4) Vertical scaling, 5) Examples: PostgreSQL, MySQL. NoSQL: 1) Flexible schema, 2) Horizontal scaling, 3) Types: Document (MongoDB), Key-Value (Redis), Column (Cassandra), Graph (Neo4j), 4) Eventually consistent, 5) Better for: unstructured data, high traffic, rapid development. Choose SQL for: complex queries, transactions, structured data. Choose NoSQL for: scalability, flexibility, real-time data.',
      'category': 'Software Engineering',
      'difficulty': 'Intermediate',
    },
    {
      'question': 'What is CI/CD and why is it important?',
      'answer': 'CI/CD (Continuous Integration/Continuous Deployment) automates software delivery. CI: Automatically build and test code on every commit. Catches bugs early. CD: Automatically deploy to production after tests pass. Benefits: 1) Faster releases, 2) Fewer bugs in production, 3) Automated testing, 4) Consistent deployments, 5) Quick rollbacks. Tools: GitHub Actions, GitLab CI, Jenkins, CircleCI. Pipeline stages: 1) Code commit, 2) Build, 3) Test (unit, integration), 4) Deploy to staging, 5) Deploy to production. Essential for modern development.',
      'category': 'Software Engineering',
      'difficulty': 'Intermediate',
    },

    // ═══════════════════════════════════════════════════════════════
    // BEHAVIORAL QUESTIONS
    // ═══════════════════════════════════════════════════════════════
    {
      'question': 'Tell me about a challenging bug you fixed and how you approached it.',
      'answer': 'Use STAR method (Situation, Task, Action, Result). Example: "In a Flutter app, users reported random crashes. I: 1) Reproduced the issue consistently, 2) Checked crash logs and stack traces, 3) Used Flutter DevTools to profile memory, 4) Found a memory leak in image caching, 5) Implemented proper disposal in StatefulWidget, 6) Added automated tests to prevent regression. Result: Crashes reduced by 95%, app rating improved. Key: Systematic debugging, using tools, documenting findings, preventing future issues."',
      'category': 'Behavioral',
      'difficulty': 'General',
    },
    {
      'question': 'How do you stay updated with new technologies and best practices?',
      'answer': 'Multiple approaches: 1) Follow official docs and release notes, 2) Read tech blogs (Medium, Dev.to), 3) Watch conference talks (Flutter Engage, React Conf), 4) Contribute to open source, 5) Build side projects with new tech, 6) Join developer communities (Discord, Reddit), 7) Take online courses (Udemy, Coursera), 8) Attend local meetups, 9) Follow industry leaders on Twitter/LinkedIn, 10) Read technical books. Balance: Learn fundamentals deeply, explore new tools broadly. Apply learning in real projects.',
      'category': 'Behavioral',
      'difficulty': 'General',
    },
    {
      'question': 'Describe your experience working in a team and handling disagreements.',
      'answer': 'Use STAR method. Example: "On a React Native project, team disagreed on state management (Redux vs Context API). I: 1) Organized a technical discussion, 2) Listed pros/cons of each approach, 3) Created proof-of-concepts for both, 4) Measured performance and developer experience, 5) Considered team expertise and project needs, 6) Reached consensus on Context API for simplicity. Result: Faster development, easier onboarding. Key: Listen to all perspectives, use data to decide, focus on project goals, maintain respect."',
      'category': 'Behavioral',
      'difficulty': 'General',
    },
  ];

  /// Get questions by category
  static List<Map<String, String>> getQuestionsByCategory(String category) {
    return interviewQuestions
        .where((q) => q['category'] == category)
        .toList();
  }

  /// Get all unique categories
  static List<String> getAllCategories() {
    return interviewQuestions
        .map((q) => q['category']!)
        .toSet()
        .toList();
  }

  /// Get random question
  static Map<String, String> getRandomQuestion() {
    interviewQuestions.shuffle();
    return interviewQuestions.first;
  }

  /// Get questions by difficulty
  static List<Map<String, String>> getQuestionsByDifficulty(String difficulty) {
    return interviewQuestions
        .where((q) => q['difficulty'] == difficulty)
        .toList();
  }
}
