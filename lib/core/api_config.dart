/// Centralized API configuration
/// Now using Gemini AI for job generation - No CORS issues!
class ApiConfig {
  // ─── Gemini API Settings (PRIMARY) ────────────────────────────────
  /// Your Gemini API key from Google AI Studio
  /// Get it from: https://makersuite.google.com/app/apikey
  static const String geminiApiKey = 'AIzaSyAbjJJAc7HdTk907ZVVbsAvBCuUq4O8fKE';
  
  /// Gemini model to use (1.5 Flash is fast and cost-effective)
  static const String geminiModel = 'gemini-1.5-flash';

  // ─── Common Settings ─────────────────────────────────────────────
  /// Default location filter for job searches
  static const String defaultLocation = 'Pakistan';

  /// Number of results per request
  static const int resultsPerPage = 10;

  /// HTTP request timeout in seconds
  static const int requestTimeoutSeconds = 30;

  /// Cache validity duration in minutes
  static const int cacheValidityMinutes = 60;
}
