import 'package:block_app/constants/app_colors.dart' as colors;
import 'package:material_ui/material_ui.dart';

class SocialButton extends StatelessWidget {
  const SocialButton({super.key, required this.icon, this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed ?? () {},
      style: OutlinedButton.styleFrom(
        shape: const CircleBorder(),
        side: BorderSide(
          color: colors.greenColor.withValues(alpha: 0.95),
          width: 2.0,
        ),
        padding: const EdgeInsets.all(14),
        backgroundColor: colors.greenColor.withValues(alpha: 0.06),
        foregroundColor: colors.whiteColor,
        overlayColor: colors.greenColor.withValues(alpha: 0.18),
        elevation: 4,
        shadowColor: colors.greenColor.withValues(alpha: 0.35),
      ),
      child: Icon(icon, color: colors.whiteColor, size: 28),
    );
  }
}
