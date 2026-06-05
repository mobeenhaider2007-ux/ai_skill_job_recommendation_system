import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/chat_message.dart';

class ChatbotController extends GetxController {
  final _storage = GetStorage();
  
  var messages = <ChatMessage>[].obs;
  var isTyping = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadMessages();
    
    // Add welcome message if no messages exist
    if (messages.isEmpty) {
      _addBotMessage(
        'Hello! 👋 I\'m your AI Career Assistant. I can help you with:\n\n'
        '• Career advice and guidance\n'
        '• Skill development tips\n'
        '• Interview preparation\n'
        '• Job search strategies\n'
        '• Salary negotiations\n\n'
        'What would you like to know?'
      );
    }
  }

  void _loadMessages() {
    final savedMessages = _storage.read<List>('chatMessages');
    if (savedMessages != null && savedMessages.isNotEmpty) {
      messages.assignAll(
        savedMessages.map((m) => ChatMessage.fromJson(Map<String, dynamic>.from(m as Map))).toList(),
      );
    }
  }

  void _saveMessages() {
    _storage.write('chatMessages', messages.map((m) => m.toJson()).toList());
  }

  void sendMessage(String text) {
    if (text.trim().isEmpty) return;

    // Add user message
    final userMessage = ChatMessage(
      text: text.trim(),
      isUser: true,
      timestamp: DateTime.now(),
    );
    messages.add(userMessage);
    _saveMessages();

    // Simulate AI typing
    isTyping.value = true;

    // Generate AI response after delay
    Future.delayed(const Duration(milliseconds: 1500), () {
      final response = _generateResponse(text.toLowerCase());
      _addBotMessage(response);
      isTyping.value = false;
    });
  }

  void _addBotMessage(String text) {
    final botMessage = ChatMessage(
      text: text,
      isUser: false,
      timestamp: DateTime.now(),
    );
    messages.add(botMessage);
    _saveMessages();
  }

  String _generateResponse(String userInput) {
    // Career advice keywords
    if (userInput.contains('career') || userInput.contains('job') || userInput.contains('work')) {
      return _getCareerAdvice(userInput);
    }
    
    // Skill-related keywords
    if (userInput.contains('skill') || userInput.contains('learn') || userInput.contains('study')) {
      return _getSkillAdvice(userInput);
    }
    
    // Interview keywords
    if (userInput.contains('interview') || userInput.contains('prepare')) {
      return _getInterviewAdvice(userInput);
    }
    
    // Salary keywords
    if (userInput.contains('salary') || userInput.contains('pay') || userInput.contains('money')) {
      return _getSalaryAdvice(userInput);
    }
    
    // Resume/CV keywords
    if (userInput.contains('resume') || userInput.contains('cv')) {
      return _getResumeAdvice(userInput);
    }
    
    // Flutter keywords
    if (userInput.contains('flutter') || userInput.contains('dart')) {
      return _getFlutterAdvice(userInput);
    }
    
    // Python keywords
    if (userInput.contains('python')) {
      return _getPythonAdvice(userInput);
    }
    
    // General greetings
    if (userInput.contains('hello') || userInput.contains('hi') || userInput.contains('hey')) {
      return 'Hello! 😊 How can I assist you with your career today?';
    }
    
    if (userInput.contains('thank')) {
      return 'You\'re welcome! Feel free to ask me anything else about your career. I\'m here to help! 🚀';
    }
    
    // Default response
    return _getDefaultResponse();
  }

  String _getCareerAdvice(String input) {
    final responses = [
      'Great question about careers! 🎯\n\n'
      'Here\'s my advice:\n\n'
      '1. **Focus on in-demand skills**: Tech skills like Flutter, Python, and Cloud are highly sought after.\n\n'
      '2. **Build a portfolio**: Showcase real projects on GitHub. Employers love seeing actual work.\n\n'
      '3. **Network actively**: Connect with professionals on LinkedIn. 70% of jobs are filled through networking!\n\n'
      '4. **Keep learning**: Technology evolves fast. Dedicate time daily to learning new skills.\n\n'
      'What specific area would you like to explore?',
      
      'Career growth is a journey! 🚀\n\n'
      'Key strategies:\n\n'
      '• **Specialize first, then diversify**: Master one skill deeply, then expand.\n\n'
      '• **Seek mentorship**: Find someone 2-3 years ahead of you in your desired path.\n\n'
      '• **Document your journey**: Write blogs, create tutorials. Teaching solidifies learning.\n\n'
      '• **Apply strategically**: Quality over quantity. Tailor each application.\n\n'
      'Need help with a specific career decision?',
      
      'Let me share some career insights! 💡\n\n'
      'The tech industry values:\n\n'
      '1. **Problem-solving ability** over memorization\n'
      '2. **Continuous learning** mindset\n'
      '3. **Communication skills** - explain complex ideas simply\n'
      '4. **Portfolio projects** - show, don\'t just tell\n'
      '5. **Collaboration** - teamwork makes the dream work\n\n'
      'Focus on these and you\'ll stand out! What\'s your next career goal?',
    ];
    
    return responses[DateTime.now().second % responses.length];
  }

  String _getSkillAdvice(String input) {
    final responses = [
      'Excellent focus on skill development! 📚\n\n'
      'Here\'s my learning roadmap:\n\n'
      '**Phase 1: Foundation (2-3 months)**\n'
      '• Pick ONE skill to master first\n'
      '• Follow official documentation\n'
      '• Build 3-5 small projects\n\n'
      '**Phase 2: Depth (2-3 months)**\n'
      '• Tackle complex projects\n'
      '• Contribute to open source\n'
      '• Learn best practices\n\n'
      '**Phase 3: Breadth (ongoing)**\n'
      '• Add complementary skills\n'
      '• Stay updated with trends\n\n'
      'Which skill are you focusing on?',
      
      'Smart thinking about skills! 🎓\n\n'
      'Top skills for 2026:\n\n'
      '1. **AI/ML** - Huge demand, high pay\n'
      '2. **Cloud (AWS/Azure)** - Every company needs it\n'
      '3. **Mobile Dev (Flutter/React Native)** - Apps everywhere\n'
      '4. **Python** - Versatile and powerful\n'
      '5. **DevOps** - Critical for modern development\n\n'
      'Pro tip: Combine 2-3 complementary skills for maximum impact!\n\n'
      'What skill interests you most?',
      
      'Let\'s talk skill strategy! 💪\n\n'
      'The 70-20-10 Learning Rule:\n\n'
      '• **70%** - Learn by doing (build projects)\n'
      '• **20%** - Learn from others (courses, mentors)\n'
      '• **10%** - Learn from theory (books, docs)\n\n'
      'Most people do the opposite! Focus on building real things.\n\n'
      'Also, teach what you learn. It solidifies knowledge and builds your brand.\n\n'
      'Ready to start a project?',
    ];
    
    return responses[DateTime.now().second % responses.length];
  }

  String _getInterviewAdvice(String input) {
    final responses = [
      'Interview prep is crucial! 🎯\n\n'
      'My proven strategy:\n\n'
      '**Before the interview:**\n'
      '• Research the company deeply\n'
      '• Practice common questions (use our Interview Prep feature!)\n'
      '• Prepare 3-5 projects to discuss\n'
      '• Have questions ready for them\n\n'
      '**During the interview:**\n'
      '• Think out loud - show your process\n'
      '• Ask clarifying questions\n'
      '• Be honest about what you don\'t know\n'
      '• Show enthusiasm!\n\n'
      '**After:**\n'
      '• Send a thank-you email within 24 hours\n'
      '• Follow up if you don\'t hear back\n\n'
      'What type of interview are you preparing for?',
      
      'Let\'s ace that interview! 🌟\n\n'
      'Common mistakes to avoid:\n\n'
      '❌ Not preparing examples of your work\n'
      '❌ Speaking negatively about past employers\n'
      '❌ Not asking any questions\n'
      '❌ Memorizing answers (be natural!)\n'
      '❌ Arriving late or unprepared\n\n'
      '✅ Instead:\n'
      '• Use the STAR method (Situation, Task, Action, Result)\n'
      '• Show genuine interest in the role\n'
      '• Demonstrate problem-solving skills\n'
      '• Be yourself - authenticity wins!\n\n'
      'Need help with specific interview questions?',
    ];
    
    return responses[DateTime.now().second % responses.length];
  }

  String _getSalaryAdvice(String input) {
    final responses = [
      'Let\'s talk compensation! 💰\n\n'
      'Salary negotiation tips:\n\n'
      '1. **Research first**: Use our Salary Estimator to know your worth\n'
      '2. **Never give a number first**: Let them make the initial offer\n'
      '3. **Consider total compensation**: Benefits, equity, remote work\n'
      '4. **Be confident**: You\'re worth it!\n'
      '5. **Have a walk-away number**: Know your minimum\n\n'
      'Pro tip: The best time to negotiate is AFTER the offer, not during interviews.\n\n'
      'Check the Analytics screen for your estimated salary range!',
      
      'Salary insights for you! 📊\n\n'
      'Average tech salaries (2026):\n\n'
      '• **Entry Level**: \$50k-\$70k\n'
      '• **Mid Level**: \$75k-\$110k\n'
      '• **Senior Level**: \$100k-\$150k+\n\n'
      'Factors that increase salary:\n'
      '✅ In-demand skills (AI, Cloud, Mobile)\n'
      '✅ Multiple complementary skills\n'
      '✅ Portfolio of real projects\n'
      '✅ Open source contributions\n'
      '✅ Location (remote = more options)\n\n'
      'Your skills directly impact your earning potential. Keep learning!',
    ];
    
    return responses[DateTime.now().second % responses.length];
  }

  String _getResumeAdvice(String input) {
    return 'Resume tips for tech professionals! 📄\n\n'
        '**Structure:**\n'
        '1. Contact info + LinkedIn/GitHub\n'
        '2. Professional summary (2-3 lines)\n'
        '3. Skills (categorized)\n'
        '4. Experience (focus on impact)\n'
        '5. Projects (with links!)\n'
        '6. Education\n\n'
        '**Pro tips:**\n'
        '• Use action verbs (Built, Developed, Implemented)\n'
        '• Quantify achievements (Improved performance by 40%)\n'
        '• Keep it to 1-2 pages\n'
        '• Tailor for each job\n'
        '• Include GitHub/portfolio links\n\n'
        'Use our CV Parser feature to auto-fill your skills!';
  }

  String _getFlutterAdvice(String input) {
    return 'Flutter is an excellent choice! 🎨\n\n'
        'Why Flutter is hot in 2026:\n\n'
        '• **One codebase** for iOS, Android, Web, Desktop\n'
        '• **Fast development** with hot reload\n'
        '• **Beautiful UI** out of the box\n'
        '• **Growing demand** - companies love it\n'
        '• **Great community** and packages\n\n'
        'Learning path:\n'
        '1. Master Dart basics (1-2 weeks)\n'
        '2. Learn Flutter widgets (2-3 weeks)\n'
        '3. State management (GetX/Riverpod)\n'
        '4. Firebase integration\n'
        '5. Build 3-5 real apps\n\n'
        'Check our Learning Roadmap for detailed resources!';
  }

  String _getPythonAdvice(String input) {
    return 'Python is incredibly versatile! 🐍\n\n'
        'Why Python is powerful:\n\n'
        '• **Easy to learn** - great for beginners\n'
        '• **Versatile** - web, data, AI, automation\n'
        '• **High demand** - used everywhere\n'
        '• **Great libraries** - tons of tools\n'
        '• **High salary** - especially with AI/ML\n\n'
        'Career paths with Python:\n'
        '1. **Web Development** (Django/Flask)\n'
        '2. **Data Science** (Pandas/NumPy)\n'
        '3. **AI/ML** (TensorFlow/PyTorch)\n'
        '4. **Automation** (Scripting)\n'
        '5. **Backend** (APIs)\n\n'
        'Which path interests you most?';
  }

  String _getDefaultResponse() {
    final responses = [
      'That\'s an interesting question! 🤔\n\n'
      'I can help you with:\n'
      '• Career planning and advice\n'
      '• Skill development strategies\n'
      '• Interview preparation tips\n'
      '• Salary negotiation guidance\n'
      '• Resume and portfolio advice\n\n'
      'What specific topic would you like to explore?',
      
      'I\'m here to help with your career! 💼\n\n'
      'Try asking me about:\n'
      '• "How do I prepare for interviews?"\n'
      '• "What skills should I learn?"\n'
      '• "How can I increase my salary?"\n'
      '• "Career advice for developers"\n'
      '• "How to learn Flutter/Python?"\n\n'
      'What\'s on your mind?',
      
      'Great question! Let me help you. 🚀\n\n'
      'I specialize in:\n'
      '✅ Career guidance for tech professionals\n'
      '✅ Skill development roadmaps\n'
      '✅ Interview strategies\n'
      '✅ Salary insights\n'
      '✅ Learning resources\n\n'
      'Feel free to ask me anything career-related!',
    ];
    
    return responses[DateTime.now().second % responses.length];
  }

  void clearChat() {
    messages.clear();
    _storage.remove('chatMessages');
    
    // Add welcome message
    _addBotMessage(
      'Chat cleared! 🔄\n\n'
      'I\'m ready to help you with your career questions. What would you like to know?'
    );
  }
}
