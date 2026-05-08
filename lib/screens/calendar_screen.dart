import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/calendar_grid.dart';
import '../widgets/add_event_sheet.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  int selectedDay = 8;
  int currentMonth = 5;
  int currentYear = 2025;

  // Días con eventos (diseño estático)
  final Set<int> eventDays = {3, 8, 12, 15, 21, 27};

  static const _months = [
    '', 'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
    'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre',
  ];

  static const _monthsLower = [
    '', 'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
    'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre',
  ];

  static const _weekDays = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo'];

  // Offsets: qué día de semana (L=0) cae el 1 de cada mes (2025, aproximado)
  static const _offsets = [0, 2, 5, 5, 1, 3, 6, 1, 4, 0, 2, 5, 0];

  String get _selectedLabel {
    final offset = _offsets[currentMonth];
    final dow = _weekDays[(offset + selectedDay - 1) % 7];
    return '$dow $selectedDay de ${_monthsLower[currentMonth]}';
  }

  void _prevMonth() {
    setState(() {
      currentMonth--;
      if (currentMonth < 1) { currentMonth = 12; currentYear--; }
      selectedDay = 1;
    });
  }

  void _nextMonth() {
    setState(() {
      currentMonth++;
      if (currentMonth > 12) { currentMonth = 1; currentYear++; }
      selectedDay = 1;
    });
  }

  void _openAddEvent() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.background.withOpacity(0.7),
      builder: (_) => AddEventSheet(
        selectedDate: _selectedLabel,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _Header(
              monthName: _months[currentMonth],
              year: currentYear,
              onPrev: _prevMonth,
              onNext: _nextMonth,
            ),
            _WeekLabels(),
            const Divider(color: AppColors.divider, thickness: 0.5, height: 1),
            CalendarGrid(
              selectedDay: selectedDay,
              eventDays: eventDays,
              onDaySelected: (d) => setState(() => selectedDay = d),
            ),
            const SizedBox(height: 6),
            _SelectedBadge(label: _selectedLabel, count: 2),
            const SizedBox(height: 10),
            Expanded(child: _UpcomingSection(onAdd: _openAddEvent)),
          ],
        ),
      ),
    );
  }
}

// ─── Sub-widgets ─────────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  final String monthName;
  final int year;
  final VoidCallback onPrev, onNext;
  const _Header({required this.monthName, required this.year, required this.onPrev, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _NavBtn(icon: Icons.chevron_left, onTap: onPrev),
          Column(children: [
            Text(
              monthName.toUpperCase(),
              style: const TextStyle(
                fontSize: 20, fontWeight: FontWeight.w300,
                color: AppColors.textPrimary, letterSpacing: 6,
              ),
            ),
            Text(
              '$year',
              style: const TextStyle(
                fontSize: 10, color: AppColors.textMuted, letterSpacing: 3,
              ),
            ),
          ]),
          _NavBtn(icon: Icons.chevron_right, onTap: onNext),
        ],
      ),
    );
  }
}

class _NavBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _NavBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 36, height: 36,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider, width: 0.8),
      ),
      child: Icon(icon, color: AppColors.textSecondary, size: 18),
    ),
  );
}

class _WeekLabels extends StatelessWidget {
  const _WeekLabels();
  static const _days = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Row(
        children: _days.map((d) {
          final isWeekend = d == 'S' || d == 'D';
          return Expanded(
            child: Center(
              child: Text(d,
                style: TextStyle(
                  fontSize: 10, fontWeight: FontWeight.w600,
                  letterSpacing: 2,
                  color: isWeekend ? AppColors.textMuted : AppColors.textSecondary,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _SelectedBadge extends StatelessWidget {
  final String label;
  final int count;
  const _SelectedBadge({required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.divider.withOpacity(0.5), width: 0.8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(children: [
              const Icon(Icons.calendar_today_rounded, size: 14, color: AppColors.textMuted),
              const SizedBox(width: 8),
              Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textPrimary)),
            ]),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.periwinkle.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text('$count eventos',
                style: const TextStyle(fontSize: 10, color: AppColors.periwinkle, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }
}

class _UpcomingSection extends StatelessWidget {
  final VoidCallback onAdd;
  const _UpcomingSection({required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(2)))),
          const SizedBox(height: 16),
          const Text('PRÓXIMOS EVENTOS',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 3, color: AppColors.textMuted)),
          const SizedBox(height: 12),
          _EventCard(accentColor: AppColors.periwinkle, title: 'Reunión de equipo', time: '10:00 — 11:30 h', tag: 'Trabajo'),
          const SizedBox(height: 8),
          _EventCard(accentColor: AppColors.accentLight, title: 'Revisión de proyecto', time: '15:00 — 16:00 h', tag: 'Diseño'),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            GestureDetector(
              onTap: onAdd,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
                decoration: BoxDecoration(
                  color: AppColors.periwinkle,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: AppColors.periwinkle.withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 6))],
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add_rounded, color: Color(0xFF011C40), size: 18),
                    SizedBox(width: 6),
                    Text('Nuevo evento', style: TextStyle(color: Color(0xFF011C40), fontWeight: FontWeight.w700, fontSize: 13, letterSpacing: 0.3)),
                  ],
                ),
              ),
            ),
          ]),
        ],
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  final Color accentColor;
  final String title, time, tag;
  const _EventCard({required this.accentColor, required this.title, required this.time, required this.tag});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.divider.withOpacity(0.4), width: 0.8),
      ),
      child: Row(children: [
        Container(width: 4, height: 36, decoration: BoxDecoration(color: accentColor, borderRadius: BorderRadius.circular(4))),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textPrimary)),
          const SizedBox(height: 2),
          Text(time, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
        ])),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: AppColors.periwinkle.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
          child: Text(tag, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.periwinkle)),
        ),
      ]),
    );
  }
}