import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class DayCell extends StatelessWidget {
  final int day;
  final bool isSelected;
  final bool isToday;
  final bool hasEvent;
  final VoidCallback onTap;

  const DayCell({
    super.key,
    required this.day,
    required this.isSelected,
    required this.isToday,
    required this.hasEvent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.selectedDay : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isToday && !isSelected
              ? Border.all(color: AppColors.todayBorder, width: 1.5)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$day',
              style: TextStyle(
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                color: _textColor(),
              ),
            ),
            if (hasEvent) ...[
              const SizedBox(height: 3),
              Container(
                width: 4, height: 4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected
                      ? const Color(0xFF011C40).withOpacity(0.5)
                      : AppColors.eventDot,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _textColor() {
    if (isSelected) return const Color(0xFF011C40);
    if (isToday) return AppColors.accentLight;
    return AppColors.textSecondary;
  }
}