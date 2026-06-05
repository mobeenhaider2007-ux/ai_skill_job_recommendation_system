class DailySkillByte {
  final String title;
  final String content;
  final String category;
  final String icon;
  final DateTime date;

  DailySkillByte({
    required this.title,
    required this.content,
    required this.category,
    required this.icon,
    required this.date,
  });

  /// Generate a daily skill byte based on user's skills
  static DailySkillByte generateForSkills(List<String> skills) {
    final today = DateTime.now();
    final dayOfYear = today.difference(DateTime(today.year, 1, 1)).inDays;
    
    // Use day of year to select a consistent byte for the day
    final allBytes = _getAllSkillBytes();
    final selectedByte = allBytes[dayOfYear % allBytes.length];
    
    // If user has relevant skills, prioritize those bytes
    final relevantBytes = allBytes.where((byte) {
      return skills.any((skill) => 
        byte.category.toLowerCase().contains(skill.toLowerCase()) ||
        byte.content.toLowerCase().contains(skill.toLowerCase())
      );
    }).toList();
    
    if (relevantBytes.isNotEmpty) {
      return relevantBytes[dayOfYear % relevantBytes.length];
    }
    
    return selectedByte;
  }

  static List<DailySkillByte> _getAllSkillBytes() {
    final today = DateTime.now();
    
    return [
      // Flutter Tips
      DailySkillByte(
        title: 'Flutter Hot Reload Magic',
        content: 'Did you know? Flutter\'s hot reload can preserve your app state while updating UI in milliseconds. Use it to boost productivity by 10x!',
        category: 'Flutter',
        icon: '⚡',
        date: today,
      ),
      DailySkillByte(
        title: 'Widget Tree Optimization',
        content: 'Pro tip: Use const constructors for widgets that don\'t change. This prevents unnecessary rebuilds and improves performance significantly.',
        category: 'Flutter',
        icon: '🎯',
        date: today,
      ),
      DailySkillByte(
        title: 'Flutter DevTools',
        content: 'Master Flutter DevTools to debug performance issues. The widget inspector and timeline view are game-changers for optimization.',
        category: 'Flutter',
        icon: '🔧',
        date: today,
      ),
      
      // Python Tips
      DailySkillByte(
        title: 'Python List Comprehensions',
        content: 'List comprehensions are 2x faster than traditional loops. Example: [x*2 for x in range(10)] is cleaner and more efficient!',
        category: 'Python',
        icon: '🐍',
        date: today,
      ),
      DailySkillByte(
        title: 'Python Type Hints',
        content: 'Using type hints (def greet(name: str) -> str) makes your code more maintainable and catches bugs early with tools like mypy.',
        category: 'Python',
        icon: '📝',
        date: today,
      ),
      DailySkillByte(
        title: 'Python Virtual Environments',
        content: 'Always use virtual environments (venv) to isolate project dependencies. It prevents version conflicts and keeps your system clean.',
        category: 'Python',
        icon: '📦',
        date: today,
      ),
      
      // React Native Tips
      DailySkillByte(
        title: 'React Native Performance',
        content: 'Use React.memo() and useMemo() to prevent unnecessary re-renders. This can improve your app performance by up to 50%!',
        category: 'React Native',
        icon: '⚛️',
        date: today,
      ),
      DailySkillByte(
        title: 'React Hooks Best Practice',
        content: 'Keep useEffect dependencies minimal. Only include values that should trigger the effect to avoid infinite loops and bugs.',
        category: 'React Native',
        icon: '🪝',
        date: today,
      ),
      
      // Firebase Tips
      DailySkillByte(
        title: 'Firebase Security Rules',
        content: 'Never deploy with default Firebase rules! Always implement proper security rules to protect user data and prevent unauthorized access.',
        category: 'Firebase',
        icon: '🔒',
        date: today,
      ),
      DailySkillByte(
        title: 'Firestore Indexing',
        content: 'Create composite indexes for complex queries. Firestore will prompt you with the exact index URL when needed - super convenient!',
        category: 'Firebase',
        icon: '📊',
        date: today,
      ),
      
      // Git Tips
      DailySkillByte(
        title: 'Git Commit Messages',
        content: 'Write meaningful commit messages: "feat: add user authentication" is better than "updated files". Your future self will thank you!',
        category: 'Git',
        icon: '📝',
        date: today,
      ),
      DailySkillByte(
        title: 'Git Branching Strategy',
        content: 'Use feature branches for new work. Keep main/master stable. Merge only tested, reviewed code. This prevents production disasters!',
        category: 'Git',
        icon: '🌿',
        date: today,
      ),
      
      // API Tips
      DailySkillByte(
        title: 'API Rate Limiting',
        content: 'Always implement rate limiting and caching for API calls. This prevents hitting API limits and improves app responsiveness.',
        category: 'API',
        icon: '🚦',
        date: today,
      ),
      DailySkillByte(
        title: 'REST API Best Practices',
        content: 'Use proper HTTP methods: GET for reading, POST for creating, PUT for updating, DELETE for removing. Keep your API RESTful!',
        category: 'API',
        icon: '🌐',
        date: today,
      ),
      
      // General Tech Tips
      DailySkillByte(
        title: 'Code Review Culture',
        content: 'Code reviews catch 60% of bugs before production. Always review code with empathy - focus on the code, not the person.',
        category: 'General',
        icon: '👥',
        date: today,
      ),
      DailySkillByte(
        title: 'Documentation Matters',
        content: 'Good documentation is as important as good code. Document the "why", not just the "what". Future developers will appreciate it!',
        category: 'General',
        icon: '📚',
        date: today,
      ),
      DailySkillByte(
        title: 'Test-Driven Development',
        content: 'Writing tests first (TDD) leads to better design and fewer bugs. Start small - even basic unit tests make a huge difference!',
        category: 'General',
        icon: '🧪',
        date: today,
      ),
      DailySkillByte(
        title: 'Clean Code Principles',
        content: 'Keep functions small and focused. If a function does more than one thing, split it. Single Responsibility Principle is key!',
        category: 'General',
        icon: '✨',
        date: today,
      ),
      DailySkillByte(
        title: 'Continuous Learning',
        content: 'Tech changes fast! Dedicate 30 minutes daily to learning. Read docs, watch tutorials, build side projects. Stay curious!',
        category: 'General',
        icon: '🚀',
        date: today,
      ),
      DailySkillByte(
        title: 'Debugging Techniques',
        content: 'Use console.log/print strategically. Better yet, learn to use debuggers and breakpoints. They save hours of frustration!',
        category: 'General',
        icon: '🐛',
        date: today,
      ),
      DailySkillByte(
        title: 'Version Control Daily',
        content: 'Commit often with meaningful messages. Push daily. Your code is only backed up when it\'s in the remote repository!',
        category: 'General',
        icon: '💾',
        date: today,
      ),
      DailySkillByte(
        title: 'Performance First',
        content: 'Premature optimization is evil, but ignoring performance is worse. Profile first, optimize bottlenecks, measure results.',
        category: 'General',
        icon: '⚡',
        date: today,
      ),
      DailySkillByte(
        title: 'Security Mindset',
        content: 'Never trust user input. Always validate, sanitize, and escape data. Security vulnerabilities cost companies millions!',
        category: 'General',
        icon: '🛡️',
        date: today,
      ),
      DailySkillByte(
        title: 'Responsive Design',
        content: 'Mobile-first design is crucial. 60% of web traffic is mobile. Test on real devices, not just emulators!',
        category: 'General',
        icon: '📱',
        date: today,
      ),
      DailySkillByte(
        title: 'Accessibility Matters',
        content: '15% of the world has disabilities. Use semantic HTML, ARIA labels, and test with screen readers. Make tech inclusive!',
        category: 'General',
        icon: '♿',
        date: today,
      ),
    ];
  }
}
