import 'package:google_generative_ai/google_generative_ai.dart';
import '../core/api_config.dart'; // Yahan se key uthayenge

class GeminiService {
  final model = GenerativeModel(
    model: ApiConfig.geminiModel,
    apiKey: ApiConfig.geminiApiKey,
  );

  Future<String> generateJobs(String skills) async {
    final prompt = '''
      Act as a career expert. Generate 5 realistic job postings for a developer with these skills: $skills.
      Return the output as a JSON list of objects with keys: "title", "company", "description", "location".
      Do not include any other text.
    ''';

    final response = await model.generateContent([Content.text(prompt)]);
    return response.text ?? '[]';
  }
}