import 'package:block_app/constants/app_colors.dart' as colors;
import 'package:block_app/constants/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class FeatureCard extends StatelessWidget {
  const FeatureCard({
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
          colors: [colors.purpleColor, colors.darkPurpleColor],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: colors.whiteColor.withValues(alpha: 0.18),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.purpleColor.withValues(alpha: 0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(title, style: AppTypography.cardTitle),
            const SizedBox(height: 8.0),
            Text(
              description,
              style: AppTypography.cardBody,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
