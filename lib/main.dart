import 'package:block_app/constants/app_colors.dart' as colors;
import 'package:material_ui/material_ui.dart';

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
      // 1. Apply a dark theme with a pure black background
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: colors.blackColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: colors.purpleColor,
          foregroundColor: colors.whiteColor,
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          // 2. Change AppBar background to black (or keep Colors.blue if preferred)
          backgroundColor: colors.purpleColor,
          title: const Text(
            'Flutter Blocks App',
            style: TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.w500,
              color: colors.whiteColor,
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.menu),
            style: ButtonStyle(
              foregroundColor: WidgetStateProperty.all<Color>(
                colors.whiteColor,
              ),
            ),
            onPressed: () {
              // Handle menu button press
            },
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  "User Interfaces with Flutter",
                  style: TextStyle(
                    color: colors.whiteColor,
                    fontSize: 22.0,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 16.0),
                Container(
                  decoration: BoxDecoration(
                    color: colors.greenColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since 1966, when designers at Letraset and James Mosley, the librarian at St Bride Printing Library in London, took a 1914 Cicero translation and scrambled it to make dummy text for Letraset's Body Type sheets.",
                      style: TextStyle(
                        color: colors.blackColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                ),
                SizedBox(height: 20.0),
                Row(
                  children: [
                    Expanded(
                      child: AspectRatio(
                        aspectRatio: 1.0, // 1:1 ratio makes it a perfect square
                        child: Container(
                          color: colors.purpleColor,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              children: [
                                Text(
                                  'Open-Source',
                                  style: TextStyle(
                                    color: colors.whiteColor,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 8.0),
                                Text(
                                  "There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour",
                                  style: TextStyle(
                                    color: colors.whiteColor,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 25), // Space between squares
                    Expanded(
                      child: AspectRatio(
                        aspectRatio: 1.0, // 1:1 ratio makes it a perfect square
                        child: Container(
                          color: colors.purpleColor,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              children: [
                                Text(
                                  'Widget Tree',
                                  style: TextStyle(
                                    color: colors.whiteColor,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                SizedBox(height: 8.0),
                                Text(
                                  "There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour",
                                  style: TextStyle(
                                    color: colors.whiteColor,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
