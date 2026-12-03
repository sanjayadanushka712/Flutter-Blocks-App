import 'package:block_app/constants/app_colors.dart' as colors;
import 'package:block_app/constants/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class HighlightCard extends StatelessWidget {
  const HighlightCard({
    super.key,
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.yellowColor, colors.darkYellowColor],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: colors.whiteColor.withValues(alpha: 0.28),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.yellowColor.withValues(alpha: 0.24),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTypography.highlightTitle),
            const SizedBox(height: 8.0),
            Text(description, style: AppTypography.highlightBody),
          ],
        ),
      ),
    );
  }
}
