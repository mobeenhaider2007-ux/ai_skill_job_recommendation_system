import 'package:flutter_test/flutter_test.dart';

import 'package:ai_skill_job_recommendation_system/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AISkillJobApp(isLoggedIn: false));

    // Verify that splash screen text is shown.
    expect(find.text('AI SKILL & JOB'), findsOneWidget);
  });
}
