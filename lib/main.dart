import 'package:block_app/components/components.dart';
import 'package:block_app/constants/app_colors.dart' as colors;
import 'package:block_app/constants/app_typography.dart';
import 'package:material_ui/material_ui.dart';

const String _introText =
    "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since 1966, when designers at Letraset and James Mosley, the librarian at St Bride Printing Library in London, took a 1914 Cicero translation and scrambled it to make dummy text for Letraset's Body Type sheets.";

const String _cardText =
    "There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour";

const String _flutterText =
    "Flutter is an open-source UI software development kit created by Google. It is used to develop cross platform applications for Android, iOS, Linux, Mac, Windows, Google Fuchsia, and the web from a single codebase.";

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Blocks App',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: colors.blackColor,
        appBarTheme: AppBarTheme(
          backgroundColor: colors.purpleColor,
          foregroundColor: colors.whiteColor,
          elevation: 8,
          shadowColor: colors.purpleColor.withValues(alpha: 0.45),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: colors.purpleColor,
          title: Text('Flutter Blocks App', style: AppTypography.appBarTitle),
          leading: IconButton(
            icon: const Icon(Icons.menu),
            style: ButtonStyle(
              foregroundColor: WidgetStateProperty.all<Color>(
                colors.whiteColor,
              ),
              overlayColor: WidgetStateProperty.all<Color>(
                colors.whiteColor.withValues(alpha: 0.14),
              ),
            ),
            onPressed: () {
              // Handle menu button press
            },
          ),
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    "User Interfaces with Flutter",
                    style: AppTypography.sectionHeading,
                  ),
                  const SizedBox(height: 16.0),
                  Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [colors.greenColor, colors.lightGreenColor],
                      ),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: colors.whiteColor.withValues(alpha: 0.22),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: colors.greenColor.withValues(alpha: 0.28),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        _introText,
                        style: AppTypography.introText,
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20.0),
                  Row(
                    children: [
                      Expanded(
                        child: AspectRatio(
                          aspectRatio: 1.0,
                          child: FeatureCard(
                            title: 'Open-Source',
                            description: _cardText,
                          ),
                        ),
                      ),
                      const SizedBox(width: 25),
                      Expanded(
                        child: AspectRatio(
                          aspectRatio: 1.0,
                          child: FeatureCard(
                            title: 'Widget Tree',
                            description: _cardText,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  HighlightCard(title: 'Open-Source', description: _cardText),
                  const SizedBox(height: 20),
                  HighlightCard(title: 'Open-Source', description: _cardText),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: AspectRatio(
                          aspectRatio: 1.0,
                          child: IconCard(
                            icon: Icons.fmd_good_sharp,
                            iconColor: colors.blackColor,
                            startColor: colors.greenColor,
                            endColor: colors.darkGreenColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 25),
                      Expanded(
                        child: AspectRatio(
                          aspectRatio: 1.0,
                          child: IconCard(
                            icon: Icons.flutter_dash,
                            iconColor: colors.whiteColor,
                            startColor: colors.purpleColor,
                            endColor: colors.darkPurpleColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Divider(color: colors.grayColor, thickness: 3),
                  const SizedBox(height: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Open-Source', style: AppTypography.contentTitle),
                      const SizedBox(height: 10),
                      Text(
                        _flutterText,
                        style: AppTypography.contentBody,
                        textAlign: TextAlign.left,
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      SocialButton(icon: Icons.facebook),
                      SocialButton(icon: Icons.facebook),
                      SocialButton(icon: Icons.facebook),
                      SocialButton(icon: Icons.facebook),
                      SocialButton(icon: Icons.facebook),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
