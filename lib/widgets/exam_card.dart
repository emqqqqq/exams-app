import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../utils/app_colors.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final accent = isPast ? AppColors.past : AppColors.primary;

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      color: isPast ? AppColors.pastCard : Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        onTap: onTap,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 5, color: accent),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: accent,
                        child: const Icon(Icons.menu_book,
                            color: Colors.white, size: 26),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              exam.subjectName,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: isPast
                                    ? AppColors.textMuted
                                    : AppColors.textDark,
                              ),
                            ),
                            const SizedBox(height: 6),
                            _InfoRow(
                              icon: Icons.calendar_today,
                              text: exam.formattedDate,
                              color: accent,
                            ),
                            const SizedBox(height: 3),
                            _InfoRow(
                              icon: Icons.access_time,
                              text: exam.formattedTime,
                              color: accent,
                            ),
                            const SizedBox(height: 3),
                            _InfoRow(
                              icon: Icons.location_on,
                              text: exam.roomsText,
                              color: accent,
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.chevron_right, color: accent),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _InfoRow({
    required this.icon,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textMuted,
            ),
          ),
        ),
      ],
    );
  }
}