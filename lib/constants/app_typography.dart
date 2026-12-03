import 'package:block_app/constants/app_colors.dart' as colors;
import 'package:material_ui/material_ui.dart';

class AppTypography {
  const AppTypography._();

  static final TextStyle appBarTitle = TextStyle(
    fontSize: 24.0,
    fontWeight: FontWeight.w600,
    color: colors.whiteColor,
    letterSpacing: 0.8,
    shadows: [
      Shadow(
        color: colors.blackColor.withValues(alpha: 0.35),
        blurRadius: 8,
        offset: Offset(0, 2),
      ),
    ],
  );

  static final TextStyle sectionHeading = TextStyle(
    color: colors.whiteColor,
    fontSize: 22.0,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.8,
    shadows: [
      Shadow(color: colors.purpleColor.withValues(alpha: 0.25), blurRadius: 12),
    ],
  );

  static final TextStyle introText = TextStyle(
    color: colors.blackColor,
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle cardTitle = TextStyle(
    color: colors.whiteColor,
    fontSize: 15,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.6,
  );

  static final TextStyle cardBody = TextStyle(
    color: colors.whiteColor,
    fontSize: 11,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle highlightTitle = TextStyle(
    color: colors.blackColor,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.6,
  );

  static final TextStyle highlightBody = TextStyle(
    color: colors.blackColor,
    fontSize: 11,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle contentTitle = TextStyle(
    color: colors.whiteColor,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.6,
  );

  static final TextStyle contentBody = TextStyle(
    color: colors.grayColor,
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );
}
