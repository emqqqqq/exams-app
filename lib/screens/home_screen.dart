import 'package:flutter/material.dart';
import '../data/exams_data.dart';
import '../models/exam.dart';
import '../utils/app_colors.dart';
import '../widgets/exam_card.dart';
import '../widgets/exams_count_badge.dart';
import 'exam_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  static const String studentIndex = '233128';

  const HomeScreen({super.key});

  void _openDetails(BuildContext context, Exam exam) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ExamDetailScreen(exam: exam)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Exam> exams = [...examsData];
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: Text('Распоред за испити - $studentIndex'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 16),
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.only(top: 8, bottom: 28),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: const Icon(Icons.school, color: Colors.white, size: 52),
          ),

          ...exams.map(
                (exam) => ExamCard(
              exam: exam,
              onTap: () => _openDetails(context, exam),
            ),
          ),
        ],
      ),
      bottomNavigationBar: ExamsCountBadge(total: exams.length),
    );
  }
}