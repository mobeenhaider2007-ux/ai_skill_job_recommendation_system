import 'package:url_launcher/url_launcher.dart';

/// Service for opening Google Search queries for skill research,
/// company careers, and LinkedIn profiles.
class GoogleSearchService {
  /// Opens Google Search to learn about a missing skill.
  /// e.g., "How to learn React roadmap"
  static Future<void> openSkillResearch(String skillName) async {
    final query = Uri.encodeComponent('How to learn $skillName roadmap');
    final url = Uri.parse('https://www.google.com/search?q=$query');
    await _launchUrl(url);
  }

  /// Opens Google Search for a company's careers page.
  /// e.g., "Google careers jobs"
  static Future<void> openCompanyCareers(String companyName) async {
    final query = Uri.encodeComponent('$companyName careers jobs');
    final url = Uri.parse('https://www.google.com/search?q=$query');
    await _launchUrl(url);
  }

  /// Opens Google Search for a company's LinkedIn page.
  /// e.g., "Google LinkedIn company"
  static Future<void> openCompanyLinkedIn(String companyName) async {
    final query = Uri.encodeComponent('$companyName LinkedIn company');
    final url = Uri.parse('https://www.google.com/search?q=$query');
    await _launchUrl(url);
  }

  /// Opens the direct job application URL.
  static Future<void> openJobPosting(String applyUrl) async {
    if (applyUrl.isEmpty) return;
    final url = Uri.parse(applyUrl);
    await _launchUrl(url);
  }

  /// Opens a custom Google Search query.
  static Future<void> openCustomSearch(String searchQuery) async {
    final query = Uri.encodeComponent(searchQuery);
    final url = Uri.parse('https://www.google.com/search?q=$query');
    await _launchUrl(url);
  }

  /// Internal URL launcher with error handling.
  static Future<void> _launchUrl(Uri url) async {
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }
}
