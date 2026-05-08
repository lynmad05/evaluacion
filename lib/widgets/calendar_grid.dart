import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'day_cell.dart';

class CalendarGrid extends StatelessWidget {
  final int selectedDay;
  final Set<int> eventDays;
  final ValueChanged<int> onDaySelected;

  static const int _today = 8; // día actual (diseño estático)

  // Offsets por mes para 2025 (L=0)
  static const _offsets = [0, 2, 5, 5, 1, 3, 6, 1, 4, 0, 2, 5, 0];
  static const _daysInMonth = [0, 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];

  const CalendarGrid({
    super.key,
    required this.selectedDay,
    required this.eventDays,
    required this.onDaySelected,
  });

  @override
  Widget build(BuildContext context) {
    // Para el diseño: usamos Mayo (mes 5)
    const int month = 5;
    final int offset = _offsets[month];
    final int total = _daysInMonth[month];
    final int rows = ((offset + total) / 7).ceil();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: rows * 7,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
          mainAxisSpacing: 4,
          crossAxisSpacing: 2,
          childAspectRatio: 0.88,
        ),
        itemBuilder: (context, index) {
          final day = index - offset + 1;
          if (day < 1 || day > total) return const SizedBox.shrink();
          return DayCell(
            day: day,
            isSelected: day == selectedDay,
            isToday: day == _today,
            hasEvent: eventDays.contains(day),
            onTap: () => onDaySelected(day),
          );
        },
      ),
    );
  }
}