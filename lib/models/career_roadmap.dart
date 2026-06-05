class LearningResource {
  final String title;
  final String type; // 'youtube', 'book', 'course', 'documentation', 'website'
  final String url;
  final String? author;
  final bool isFree;

  LearningResource({
    required this.title,
    required this.type,
    required this.url,
    this.author,
    this.isFree = true,
  });
}

class RoadmapStep {
  final String title;
  final String description;
  final String duration;
  final List<LearningResource> resources;

  RoadmapStep({
    required this.title,
    required this.description,
    required this.duration,
    required this.resources,
  });
}

class CareerRoadmap {
  final String skillName;
  final List<RoadmapStep> steps;
  final String estimatedTime;
  final String difficulty;

  CareerRoadmap({
    required this.skillName,
    required this.steps,
    required this.estimatedTime,
    required this.difficulty,
  });

  /// Get roadmap with real learning resources for any skill
  static CareerRoadmap getRoadmapForSkill(String skillName) {
    final roadmaps = _realRoadmaps();
    return roadmaps[skillName.toLowerCase()] ?? _getDefaultRoadmap(skillName);
  }

  static Map<String, CareerRoadmap> _realRoadmaps() {
    return {
      'flutter': CareerRoadmap(
        skillName: 'Flutter',
        estimatedTime: '3-4 months',
        difficulty: 'Intermediate',
        steps: [
          RoadmapStep(
            title: '1. Master Dart & Flutter Basics',
            description: 'Learn Dart language fundamentals and Flutter widgets',
            duration: '4-6 weeks',
            resources: [
              LearningResource(
                title: 'Flutter Official Documentation',
                type: 'documentation',
                url: 'https://docs.flutter.dev/',
                isFree: true,
              ),
              LearningResource(
                title: 'Flutter Tutorial for Beginners - freeCodeCamp',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=VPvVD8t02U8',
                author: 'freeCodeCamp',
                isFree: true,
              ),
              LearningResource(
                title: 'The Complete Flutter Development Bootcamp',
                type: 'course',
                url: 'https://www.udemy.com/course/flutter-bootcamp-with-dart/',
                author: 'Angela Yu',
                isFree: false,
              ),
              LearningResource(
                title: 'Flutter in Action',
                type: 'book',
                url: 'https://www.manning.com/books/flutter-in-action',
                author: 'Eric Windmill',
                isFree: false,
              ),
              LearningResource(
                title: 'Dart Programming Tutorial - Full Course',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=Ej_Pcr4uC2Q',
                author: 'freeCodeCamp',
                isFree: true,
              ),
            ],
          ),
          RoadmapStep(
            title: '2. Build Real-World Projects',
            description: 'Create production-ready apps with state management and APIs',
            duration: '6-8 weeks',
            resources: [
              LearningResource(
                title: 'Flutter & Firebase Course - Build a Full App',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=sfA3NWDBPZ4',
                author: 'The Net Ninja',
                isFree: true,
              ),
              LearningResource(
                title: 'GetX State Management - Complete Guide',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=CNpXbeI_slw',
                author: 'The Flutter Way',
                isFree: true,
              ),
              LearningResource(
                title: 'Flutter REST API Integration',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=1rXFKhBZXxY',
                author: 'Reso Coder',
                isFree: true,
              ),
              LearningResource(
                title: 'Beginning Flutter: A Hands On Guide',
                type: 'book',
                url: 'https://www.amazon.com/Beginning-Flutter-Hands-Guide-Development/dp/1119550823',
                author: 'Marco L. Napoli',
                isFree: false,
              ),
            ],
          ),
          RoadmapStep(
            title: '3. Advanced Topics & Deployment',
            description: 'Master advanced concepts and publish to app stores',
            duration: '2-4 weeks',
            resources: [
              LearningResource(
                title: 'Flutter Advanced Course - Full Tutorial',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=d_m5csmrf7I',
                author: 'Vandad Nahavandipoor',
                isFree: true,
              ),
              LearningResource(
                title: 'Publish Flutter App to Play Store',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=g0GNuoCOtaQ',
                author: 'Flutter Explained',
                isFree: true,
              ),
              LearningResource(
                title: 'Flutter Complete Reference',
                type: 'book',
                url: 'https://www.amazon.com/Flutter-Complete-Reference-Create-beautiful/dp/1838823565',
                author: 'Alberto Miola',
                isFree: false,
              ),
            ],
          ),
        ],
      ),
      'react native': CareerRoadmap(
        skillName: 'React Native',
        estimatedTime: '3-4 months',
        difficulty: 'Intermediate',
        steps: [
          RoadmapStep(
            title: '1. JavaScript & React Fundamentals',
            description: 'Master ES6+, React hooks, and component lifecycle',
            duration: '4-6 weeks',
            resources: [
              LearningResource(
                title: 'JavaScript Full Course - freeCodeCamp',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=PkZNo7MFNFg',
                author: 'freeCodeCamp',
                isFree: true,
              ),
              LearningResource(
                title: 'React JS Full Course 2024',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=bMknfKXIFA8',
                author: 'freeCodeCamp',
                isFree: true,
              ),
              LearningResource(
                title: 'You Don\'t Know JS (Book Series)',
                type: 'book',
                url: 'https://github.com/getify/You-Dont-Know-JS',
                author: 'Kyle Simpson',
                isFree: true,
              ),
              LearningResource(
                title: 'React - The Complete Guide',
                type: 'course',
                url: 'https://www.udemy.com/course/react-the-complete-guide-incl-redux/',
                author: 'Maximilian Schwarzmüller',
                isFree: false,
              ),
            ],
          ),
          RoadmapStep(
            title: '2. React Native Development',
            description: 'Build mobile apps with React Native',
            duration: '6-8 weeks',
            resources: [
              LearningResource(
                title: 'React Native Tutorial for Beginners',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=0-S5a0eXPoc',
                author: 'Programming with Mosh',
                isFree: true,
              ),
              LearningResource(
                title: 'React Native Full Course 2024',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=AkEnidfZnCU',
                author: 'Academind',
                isFree: true,
              ),
              LearningResource(
                title: 'React Native Official Docs',
                type: 'documentation',
                url: 'https://reactnative.dev/docs/getting-started',
                isFree: true,
              ),
              LearningResource(
                title: 'Learning React Native',
                type: 'book',
                url: 'https://www.oreilly.com/library/view/learning-react-native/9781491989135/',
                author: 'Bonnie Eisenman',
                isFree: false,
              ),
            ],
          ),
          RoadmapStep(
            title: '3. Production & Deployment',
            description: 'Deploy apps and optimize performance',
            duration: '2-4 weeks',
            resources: [
              LearningResource(
                title: 'React Native App Deployment Guide',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=LE4Mgkrf7Sk',
                author: 'Unsure Programmer',
                isFree: true,
              ),
              LearningResource(
                title: 'React Native Performance Optimization',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=qjnp3YF9KKs',
                author: 'React Native School',
                isFree: true,
              ),
            ],
          ),
        ],
      ),
      'python': CareerRoadmap(
        skillName: 'Python',
        estimatedTime: '2-3 months',
        difficulty: 'Beginner',
        steps: [
          RoadmapStep(
            title: '1. Python Fundamentals',
            description: 'Learn syntax, data structures, and OOP',
            duration: '3-4 weeks',
            resources: [
              LearningResource(
                title: 'Python for Beginners - Full Course',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=rfscVS0vtbw',
                author: 'freeCodeCamp',
                isFree: true,
              ),
              LearningResource(
                title: 'Python Crash Course',
                type: 'book',
                url: 'https://nostarch.com/pythoncrashcourse2e',
                author: 'Eric Matthes',
                isFree: false,
              ),
              LearningResource(
                title: 'Automate the Boring Stuff with Python',
                type: 'book',
                url: 'https://automatetheboringstuff.com/',
                author: 'Al Sweigart',
                isFree: true,
              ),
              LearningResource(
                title: 'Python Official Tutorial',
                type: 'documentation',
                url: 'https://docs.python.org/3/tutorial/',
                isFree: true,
              ),
            ],
          ),
          RoadmapStep(
            title: '2. Web Development with Python',
            description: 'Master Django/Flask and build web applications',
            duration: '4-6 weeks',
            resources: [
              LearningResource(
                title: 'Django Tutorial - Full Course',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=F5mRW0jo-U4',
                author: 'freeCodeCamp',
                isFree: true,
              ),
              LearningResource(
                title: 'Flask Tutorial - Full Course',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=Z1RJmh_OqeA',
                author: 'freeCodeCamp',
                isFree: true,
              ),
              LearningResource(
                title: 'Two Scoops of Django',
                type: 'book',
                url: 'https://www.feldroy.com/books/two-scoops-of-django-3-x',
                author: 'Daniel Roy Greenfeld',
                isFree: false,
              ),
            ],
          ),
          RoadmapStep(
            title: '3. Advanced Python & Specialization',
            description: 'Choose: Data Science, Web, or Automation',
            duration: '3-4 weeks',
            resources: [
              LearningResource(
                title: 'Python Data Science Handbook',
                type: 'book',
                url: 'https://jakevdp.github.io/PythonDataScienceHandbook/',
                author: 'Jake VanderPlas',
                isFree: true,
              ),
              LearningResource(
                title: 'Python for Data Analysis',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=r-uOLxNrNk8',
                author: 'freeCodeCamp',
                isFree: true,
              ),
              LearningResource(
                title: 'Fluent Python',
                type: 'book',
                url: 'https://www.oreilly.com/library/view/fluent-python-2nd/9781492056348/',
                author: 'Luciano Ramalho',
                isFree: false,
              ),
            ],
          ),
        ],
      ),
      'firebase': CareerRoadmap(
        skillName: 'Firebase',
        estimatedTime: '1-2 months',
        difficulty: 'Beginner',
        steps: [
          RoadmapStep(
            title: '1. Firebase Basics',
            description: 'Setup, Authentication, and Firestore',
            duration: '2-3 weeks',
            resources: [
              LearningResource(
                title: 'Firebase Tutorial - Full Course',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=9kRgVxULbag',
                author: 'freeCodeCamp',
                isFree: true,
              ),
              LearningResource(
                title: 'Firebase Official Documentation',
                type: 'documentation',
                url: 'https://firebase.google.com/docs',
                isFree: true,
              ),
              LearningResource(
                title: 'Firebase Authentication Tutorial',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=rbuSx1yEgV8',
                author: 'The Net Ninja',
                isFree: true,
              ),
              LearningResource(
                title: 'Firestore Tutorial',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=v_hR4K4auoQ',
                author: 'Fireship',
                isFree: true,
              ),
            ],
          ),
          RoadmapStep(
            title: '2. Advanced Firebase Features',
            description: 'Cloud Functions, Storage, and Real-time Database',
            duration: '2-3 weeks',
            resources: [
              LearningResource(
                title: 'Firebase Cloud Functions Tutorial',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=DYfP-UIKxH0',
                author: 'Fireship',
                isFree: true,
              ),
              LearningResource(
                title: 'Firebase Storage Tutorial',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=YOAeBSCkArA',
                author: 'The Net Ninja',
                isFree: true,
              ),
              LearningResource(
                title: 'Firebase Cookbook',
                type: 'book',
                url: 'https://www.packtpub.com/product/firebase-cookbook/9781788296335',
                author: 'Houssem Yahiaoui',
                isFree: false,
              ),
            ],
          ),
          RoadmapStep(
            title: '3. Production Best Practices',
            description: 'Security, optimization, and monitoring',
            duration: '1-2 weeks',
            resources: [
              LearningResource(
                title: 'Firebase Security Rules',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=eW5MdE3ZcAw',
                author: 'Firebase',
                isFree: true,
              ),
              LearningResource(
                title: 'Firebase Performance Monitoring',
                type: 'documentation',
                url: 'https://firebase.google.com/docs/perf-mon',
                isFree: true,
              ),
            ],
          ),
        ],
      ),
      'git': CareerRoadmap(
        skillName: 'Git',
        estimatedTime: '2-4 weeks',
        difficulty: 'Beginner',
        steps: [
          RoadmapStep(
            title: '1. Git Fundamentals',
            description: 'Basic commands and workflow',
            duration: '1 week',
            resources: [
              LearningResource(
                title: 'Git and GitHub for Beginners',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=RGOj5yH7evk',
                author: 'freeCodeCamp',
                isFree: true,
              ),
              LearningResource(
                title: 'Pro Git Book',
                type: 'book',
                url: 'https://git-scm.com/book/en/v2',
                author: 'Scott Chacon',
                isFree: true,
              ),
              LearningResource(
                title: 'Git Official Documentation',
                type: 'documentation',
                url: 'https://git-scm.com/doc',
                isFree: true,
              ),
              LearningResource(
                title: 'Learn Git Branching (Interactive)',
                type: 'website',
                url: 'https://learngitbranching.js.org/',
                isFree: true,
              ),
            ],
          ),
          RoadmapStep(
            title: '2. GitHub & Collaboration',
            description: 'Pull requests, code reviews, and team workflow',
            duration: '1 week',
            resources: [
              LearningResource(
                title: 'GitHub Tutorial - Full Course',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=eulnSXkhE7I',
                author: 'Gwendolyn Faraday',
                isFree: true,
              ),
              LearningResource(
                title: 'GitHub Skills',
                type: 'website',
                url: 'https://skills.github.com/',
                isFree: true,
              ),
              LearningResource(
                title: 'Pull Request Best Practices',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=8lGpZkjnkt4',
                author: 'GitHub',
                isFree: true,
              ),
            ],
          ),
          RoadmapStep(
            title: '3. Advanced Git',
            description: 'Rebasing, cherry-picking, and advanced workflows',
            duration: '1-2 weeks',
            resources: [
              LearningResource(
                title: 'Advanced Git Tutorial',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=qsTthZi23VE',
                author: 'freeCodeCamp',
                isFree: true,
              ),
              LearningResource(
                title: 'Git Hooks Tutorial',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=egfuwOe8nXc',
                author: 'Fireship',
                isFree: true,
              ),
            ],
          ),
        ],
      ),
      'api integration': CareerRoadmap(
        skillName: 'API Integration',
        estimatedTime: '1-2 months',
        difficulty: 'Intermediate',
        steps: [
          RoadmapStep(
            title: '1. REST API Basics',
            description: 'HTTP methods, status codes, and JSON',
            duration: '2-3 weeks',
            resources: [
              LearningResource(
                title: 'REST API Tutorial - Full Course',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=-MTSQjw5DrM',
                author: 'freeCodeCamp',
                isFree: true,
              ),
              LearningResource(
                title: 'Postman Tutorial - Full Course',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=VywxIQ2ZXw4',
                author: 'freeCodeCamp',
                isFree: true,
              ),
              LearningResource(
                title: 'RESTful Web APIs',
                type: 'book',
                url: 'https://www.oreilly.com/library/view/restful-web-apis/9781449359713/',
                author: 'Leonard Richardson',
                isFree: false,
              ),
            ],
          ),
          RoadmapStep(
            title: '2. Authentication & Security',
            description: 'OAuth, JWT, and API security',
            duration: '2-3 weeks',
            resources: [
              LearningResource(
                title: 'OAuth 2.0 Tutorial',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=996OiexHze0',
                author: 'OktaDev',
                isFree: true,
              ),
              LearningResource(
                title: 'JWT Authentication Tutorial',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=mbsmsi7l3r4',
                author: 'Web Dev Simplified',
                isFree: true,
              ),
              LearningResource(
                title: 'API Security Best Practices',
                type: 'documentation',
                url: 'https://owasp.org/www-project-api-security/',
                isFree: true,
              ),
            ],
          ),
          RoadmapStep(
            title: '3. Advanced Integration',
            description: 'GraphQL, WebSockets, and error handling',
            duration: '2-3 weeks',
            resources: [
              LearningResource(
                title: 'GraphQL Full Course',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=ed8SzALpx1Q',
                author: 'freeCodeCamp',
                isFree: true,
              ),
              LearningResource(
                title: 'WebSockets Tutorial',
                type: 'youtube',
                url: 'https://www.youtube.com/watch?v=8ARodQ4Wlf4',
                author: 'Web Dev Simplified',
                isFree: true,
              ),
            ],
          ),
        ],
      ),
    };
  }

  static CareerRoadmap _getDefaultRoadmap(String skillName) {
    return CareerRoadmap(
      skillName: skillName,
      estimatedTime: '2-3 months',
      difficulty: 'Intermediate',
      steps: [
        RoadmapStep(
          title: '1. Learn the Fundamentals',
          description: 'Start with official documentation and basic tutorials',
          duration: '3-4 weeks',
          resources: [
            LearningResource(
              title: '$skillName Official Documentation',
              type: 'documentation',
              url: 'https://www.google.com/search?q=$skillName+official+documentation',
              isFree: true,
            ),
            LearningResource(
              title: '$skillName Tutorial for Beginners',
              type: 'youtube',
              url: 'https://www.youtube.com/results?search_query=$skillName+tutorial+for+beginners',
              author: 'Search on YouTube',
              isFree: true,
            ),
            LearningResource(
              title: '$skillName Course on Udemy',
              type: 'course',
              url: 'https://www.udemy.com/courses/search/?q=$skillName',
              isFree: false,
            ),
            LearningResource(
              title: 'freeCodeCamp $skillName',
              type: 'website',
              url: 'https://www.freecodecamp.org/news/search/?query=$skillName',
              isFree: true,
            ),
          ],
        ),
        RoadmapStep(
          title: '2. Build Practice Projects',
          description: 'Apply your knowledge with hands-on projects',
          duration: '4-6 weeks',
          resources: [
            LearningResource(
              title: '$skillName Project Ideas',
              type: 'youtube',
              url: 'https://www.youtube.com/results?search_query=$skillName+project+tutorial',
              author: 'Search on YouTube',
              isFree: true,
            ),
            LearningResource(
              title: '$skillName GitHub Projects',
              type: 'website',
              url: 'https://github.com/search?q=$skillName+projects',
              isFree: true,
            ),
            LearningResource(
              title: '$skillName on Stack Overflow',
              type: 'website',
              url: 'https://stackoverflow.com/questions/tagged/$skillName',
              isFree: true,
            ),
          ],
        ),
        RoadmapStep(
          title: '3. Master & Certify',
          description: 'Achieve proficiency and get recognized',
          duration: '2-4 weeks',
          resources: [
            LearningResource(
              title: '$skillName Advanced Topics',
              type: 'youtube',
              url: 'https://www.youtube.com/results?search_query=$skillName+advanced+tutorial',
              author: 'Search on YouTube',
              isFree: true,
            ),
            LearningResource(
              title: '$skillName Certification',
              type: 'course',
              url: 'https://www.coursera.org/search?query=$skillName',
              isFree: false,
            ),
            LearningResource(
              title: '$skillName Best Practices',
              type: 'website',
              url: 'https://www.google.com/search?q=$skillName+best+practices',
              isFree: true,
            ),
          ],
        ),
      ],
    );
  }
}
