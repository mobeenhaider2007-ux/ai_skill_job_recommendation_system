import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../core/api_config.dart';
import '../models/job_models.dart';

/// Service that generates job recommendations using Gemini AI
/// No CORS issues, no API subscriptions needed!
class JobApiService {
  late final GenerativeModel _geminiModel;

  JobApiService() {
    _geminiModel = GenerativeModel(
      model: ApiConfig.geminiModel,
      apiKey: ApiConfig.geminiApiKey,
    );
  }

  /// Generates job recommendations using Gemini AI based on user skills
  Future<List<JobModel>> searchJobsBySkills(List<String> skills) async {
    if (skills.isEmpty) {
      print('❌ [JobAPI] No skills provided');
      return [];
    }

    print('🔍 [JobAPI] Generating jobs for skills: ${skills.join(", ")}');
    print('🤖 [JobAPI] Using Gemini AI...');

    try {
      final jobs = await _generateJobsWithGemini(skills);
      if (jobs.isNotEmpty) {
        print('✅ [JobAPI] Gemini generated ${jobs.length} jobs');
        return jobs;
      }
      print('⚠️ [JobAPI] Gemini returned 0 jobs');
    } catch (e) {
      print('❌ [JobAPI] Gemini failed: $e');
      // Fall back to mock data
    }

    // Fallback to mock data if Gemini fails
    print('⚠️ [JobAPI] Using mock data as fallback');
    return _getMockJobs(skills);
  }

  /// Generate jobs using Gemini AI
  Future<List<JobModel>> _generateJobsWithGemini(List<String> skills) async {
    final skillsText = skills.join(', ');
    
    final prompt = '''
You are a job search expert. Generate 10 realistic job postings for a developer with these skills: $skillsText

Requirements:
1. Generate jobs that match the provided skills
2. Include a mix of remote and on-site positions
3. Include jobs from Pakistan and international companies
4. Provide realistic salary ranges
5. Make job descriptions detailed and professional

Return ONLY a valid JSON array with this exact structure (no markdown, no extra text):
[
  {
    "title": "Job Title",
    "company": "Company Name",
    "description": "Brief 2-3 sentence description",
    "fullDescription": "Detailed 4-5 sentence description with requirements",
    "requiredSkills": ["Skill1", "Skill2", "Skill3"],
    "salary": "Salary range with currency",
    "location": "City, Country or Remote",
    "isRemote": true or false
  }
]

Generate 10 jobs now:
''';

    print('🤖 [Gemini] Sending request...');
    final response = await _geminiModel.generateContent([Content.text(prompt)]);
    final responseText = response.text ?? '';
    
    print('🤖 [Gemini] Response received (${responseText.length} chars)');

    // Clean the response (remove markdown code blocks if present)
    String cleanedResponse = responseText.trim();
    if (cleanedResponse.startsWith('```json')) {
      cleanedResponse = cleanedResponse.substring(7);
    } else if (cleanedResponse.startsWith('```')) {
      cleanedResponse = cleanedResponse.substring(3);
    }
    if (cleanedResponse.endsWith('```')) {
      cleanedResponse = cleanedResponse.substring(0, cleanedResponse.length - 3);
    }
    cleanedResponse = cleanedResponse.trim();

    try {
      final List<dynamic> jobsJson = json.decode(cleanedResponse);
      print('🤖 [Gemini] Parsed ${jobsJson.length} jobs from response');
      
      return jobsJson.map((json) => _mapGeminiToJobModel(json)).toList();
    } catch (e) {
      print('❌ [Gemini] Failed to parse JSON: $e');
      print('❌ [Gemini] Response was: ${cleanedResponse.substring(0, cleanedResponse.length > 200 ? 200 : cleanedResponse.length)}...');
      throw Exception('Failed to parse Gemini response');
    }
  }

  /// Map Gemini response to JobModel
  JobModel _mapGeminiToJobModel(Map<String, dynamic> json) {
    return JobModel(
      title: json['title'] ?? 'Software Developer',
      company: json['company'] ?? 'Tech Company',
      requiredSkills: List<String>.from(json['requiredSkills'] ?? []),
      salary: json['salary'] ?? 'Competitive',
      description: json['description'] ?? '',
      fullDescription: json['fullDescription'] ?? json['description'] ?? '',
      hiringCompanies: [json['company'] ?? 'Tech Company'],
      location: json['location'] ?? 'Remote',
      logoUrl: '',
      applyUrl: 'https://www.linkedin.com/jobs',
      sourceApi: 'Gemini',
      postedDate: DateTime.now().toIso8601String(),
      isRemote: json['isRemote'] ?? false,
    );
  }

  /// Mock jobs for testing when Gemini is not available
  List<JobModel> _getMockJobs(List<String> skills) {
    print('🎭 [JobAPI] Generating mock jobs for: ${skills.join(", ")}');
    
    final primarySkill = skills.isNotEmpty ? skills.first : 'Software';
    
    return [
      JobModel(
        title: 'Senior $primarySkill Developer',
        company: 'Google',
        requiredSkills: skills.take(4).toList(),
        salary: '\$120k - \$180k',
        description: 'Build amazing applications with ${skills.join(", ")} for Google products.',
        fullDescription: 'We are looking for an experienced developer to join our team. You will work on cutting-edge applications using ${skills.join(", ")}. Experience with modern development practices is required.',
        location: 'Remote',
        logoUrl: '',
        applyUrl: 'https://careers.google.com',
        sourceApi: 'Mock',
        postedDate: DateTime.now().toIso8601String(),
        isRemote: true,
      ),
      JobModel(
        title: '$primarySkill Engineer',
        company: 'Meta',
        requiredSkills: skills.take(3).toList(),
        salary: '\$110k - \$160k',
        description: 'Cross-platform development for social apps.',
        fullDescription: 'Join Meta to build applications used by billions. Experience with ${skills.join(", ")} required. You will work on features that impact users worldwide.',
        location: 'Pakistan',
        logoUrl: '',
        applyUrl: 'https://www.metacareers.com',
        sourceApi: 'Mock',
        postedDate: DateTime.now().toIso8601String(),
        isRemote: false,
      ),
      JobModel(
        title: 'Full Stack Developer',
        company: 'Amazon',
        requiredSkills: skills.take(5).toList(),
        salary: '\$130k - \$190k',
        description: 'End-to-end development of scalable cloud services.',
        fullDescription: 'Amazon is seeking a Full Stack Developer to build scalable cloud services. Strong experience with ${skills.join(", ")} required.',
        location: 'Remote',
        logoUrl: '',
        applyUrl: 'https://www.amazon.jobs',
        sourceApi: 'Mock',
        postedDate: DateTime.now().toIso8601String(),
        isRemote: true,
      ),
      JobModel(
        title: '$primarySkill Developer',
        company: 'Systems Limited',
        requiredSkills: skills.take(3).toList(),
        salary: 'PKR 150k - 250k',
        description: 'Build applications for enterprise clients.',
        fullDescription: 'Systems Limited is looking for developers to work on enterprise applications. Experience with ${skills.join(", ")} required.',
        location: 'Lahore, Pakistan',
        logoUrl: '',
        applyUrl: 'https://www.systemsltd.com/careers',
        sourceApi: 'Mock',
        postedDate: DateTime.now().toIso8601String(),
        isRemote: false,
      ),
      JobModel(
        title: 'Senior Software Engineer',
        company: 'NetSol Technologies',
        requiredSkills: skills.take(4).toList(),
        salary: 'PKR 200k - 300k',
        description: 'Lead development projects.',
        fullDescription: 'NetSol Technologies seeks a Senior Developer to lead projects. Strong experience with ${skills.join(", ")} and team leadership required.',
        location: 'Karachi, Pakistan',
        logoUrl: '',
        applyUrl: 'https://www.netsoltech.com/careers',
        sourceApi: 'Mock',
        postedDate: DateTime.now().toIso8601String(),
        isRemote: false,
      ),
      JobModel(
        title: 'Software Architect',
        company: 'TPS',
        requiredSkills: skills.take(5).toList(),
        salary: 'PKR 250k - 400k',
        description: 'Design and architect scalable solutions.',
        fullDescription: 'TPS is looking for a Software Architect with expertise in ${skills.join(", ")}. You will design enterprise-level solutions.',
        location: 'Islamabad, Pakistan',
        logoUrl: '',
        applyUrl: 'https://www.tps.com.pk/careers',
        sourceApi: 'Mock',
        postedDate: DateTime.now().toIso8601String(),
        isRemote: false,
      ),
      JobModel(
        title: 'Tech Lead',
        company: 'Arbisoft',
        requiredSkills: skills.take(4).toList(),
        salary: 'PKR 300k - 450k',
        description: 'Lead technical teams and mentor developers.',
        fullDescription: 'Arbisoft seeks a Tech Lead with strong ${skills.join(", ")} skills. You will lead teams and drive technical excellence.',
        location: 'Lahore, Pakistan',
        logoUrl: '',
        applyUrl: 'https://www.arbisoft.com/careers',
        sourceApi: 'Mock',
        postedDate: DateTime.now().toIso8601String(),
        isRemote: false,
      ),
      JobModel(
        title: 'Remote $primarySkill Developer',
        company: 'Toptal',
        requiredSkills: skills.take(3).toList(),
        salary: '\$80k - \$150k',
        description: 'Work remotely with top clients worldwide.',
        fullDescription: 'Join Toptal\'s network of elite developers. Work on diverse projects using ${skills.join(", ")} for global clients.',
        location: 'Remote',
        logoUrl: '',
        applyUrl: 'https://www.toptal.com',
        sourceApi: 'Mock',
        postedDate: DateTime.now().toIso8601String(),
        isRemote: true,
      ),
      JobModel(
        title: 'Freelance $primarySkill Expert',
        company: 'Upwork',
        requiredSkills: skills.take(3).toList(),
        salary: '\$50 - \$150/hour',
        description: 'Freelance opportunities with flexible hours.',
        fullDescription: 'Find freelance projects matching your ${skills.join(", ")} expertise. Set your own rates and schedule.',
        location: 'Remote',
        logoUrl: '',
        applyUrl: 'https://www.upwork.com',
        sourceApi: 'Mock',
        postedDate: DateTime.now().toIso8601String(),
        isRemote: true,
      ),
      JobModel(
        title: 'Startup $primarySkill Developer',
        company: 'Various Startups',
        requiredSkills: skills.take(4).toList(),
        salary: 'PKR 100k - 200k + Equity',
        description: 'Join exciting startups and get equity.',
        fullDescription: 'Work with innovative startups using ${skills.join(", ")}. Competitive salary plus equity opportunities.',
        location: 'Pakistan',
        logoUrl: '',
        applyUrl: 'https://www.rozee.pk',
        sourceApi: 'Mock',
        postedDate: DateTime.now().toIso8601String(),
        isRemote: false,
      ),
    ];
  }
}
