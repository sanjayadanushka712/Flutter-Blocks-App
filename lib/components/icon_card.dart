import 'package:block_app/constants/app_colors.dart' as colors;
import 'package:material_ui/material_ui.dart';

class IconCard extends StatelessWidget {
  const IconCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.startColor,
    required this.endColor,
  });

  final IconData icon;
  final Color iconColor;
  final Color startColor;
  final Color endColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [startColor, endColor],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: colors.whiteColor.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: startColor.withValues(alpha: 0.3),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Icon(icon, color: iconColor, size: 100.0),
      ),
    );
  }
}
