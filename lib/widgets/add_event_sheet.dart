import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AddEventSheet extends StatefulWidget {
  final String selectedDate;
  const AddEventSheet({super.key, required this.selectedDate});

  @override
  State<AddEventSheet> createState() => _AddEventSheetState();
}

class _AddEventSheetState extends State<AddEventSheet> {
  int _selectedColor = 0;

  static const _tagColors = [
    AppColors.periwinkle,
    AppColors.accentLight,
    AppColors.plum,
    Color(0xFF6CC4D4),
    Color(0xFF023859),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: const EdgeInsets.fromLTRB(22, 14, 22, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle + header
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 18),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('Nuevo evento', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.periwinkle.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
                  child: const Text('×', style: TextStyle(fontSize: 20, color: AppColors.textSecondary)),
                ),
              ),
            ]),
            const SizedBox(height: 6),
            Text(widget.selectedDate,
              style: const TextStyle(fontSize: 12, color: AppColors.textMuted, letterSpacing: 0.3)),
            const SizedBox(height: 20),

            // Título
            _InputLabel('TÍTULO'),
            const SizedBox(height: 6),
            _Field(hint: 'Nombre del evento'),
            const SizedBox(height: 14),

            // Hora
            Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _InputLabel('INICIO'),
                const SizedBox(height: 6),
                _Field(hint: '09:00'),
              ])),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _InputLabel('FIN'),
                const SizedBox(height: 6),
                _Field(hint: '10:00'),
              ])),
            ]),
            const SizedBox(height: 14),

            // Color tag
            _InputLabel('COLOR'),
            const SizedBox(height: 8),
            Row(children: List.generate(_tagColors.length, (i) {
              return GestureDetector(
                onTap: () => setState(() => _selectedColor = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: 26, height: 26,
                  margin: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    color: _tagColors[i],
                    shape: BoxShape.circle,
                    border: _selectedColor == i
                        ? Border.all(color: Colors.white, width: 2.5)
                        : null,
                  ),
                ),
              );
            })),
            const SizedBox(height: 14),

            // Nota
            _InputLabel('NOTA (opcional)'),
            const SizedBox(height: 6),
            _Field(hint: 'Agrega una descripción...'),
            const SizedBox(height: 22),

            // Guardar
            SizedBox(
              width: double.infinity,
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    color: AppColors.periwinkle,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: AppColors.periwinkle.withOpacity(0.3), blurRadius: 14, offset: const Offset(0, 5))],
                  ),
                  alignment: Alignment.center,
                  child: const Text('Guardar evento',
                    style: TextStyle(color: Color(0xFF011C40), fontWeight: FontWeight.w700, fontSize: 14, letterSpacing: 0.3)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InputLabel extends StatelessWidget {
  final String text;
  const _InputLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(text,
    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 2.5, color: AppColors.textMuted));
}

class _Field extends StatelessWidget {
  final String hint;
  const _Field({required this.hint});

  @override
  Widget build(BuildContext context) => TextField(
    style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
      filled: true,
      fillColor: AppColors.background,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.divider, width: 0.8),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.divider, width: 0.8),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.periwinkle, width: 1.2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
    ),
  );
}