import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class CourseView extends StatelessWidget {
  const CourseView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text("Recommended Courses"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: const Center(
        child: Text(
          "Courses coming soon...",
          style: TextStyle(color: Colors.white54, fontSize: 16),
        ),
      ),
    );
  }
}
