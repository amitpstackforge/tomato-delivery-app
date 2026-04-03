import 'package:flutter/material.dart';

import '../screens/tomato_home_page.dart';

class TomatoApp extends StatelessWidget {
  const TomatoApp({super.key});

  @override
  Widget build(BuildContext context) {
    const tomatoRed = Color(0xFFE14B3B);
    const leafGreen = Color(0xFF2E7D32);
    const pageWhite = Colors.white;

    return MaterialApp(
      title: 'Tomato',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: tomatoRed,
          primary: tomatoRed,
          secondary: leafGreen,
          surface: pageWhite,
        ),
        scaffoldBackgroundColor: pageWhite,
        appBarTheme: const AppBarTheme(
          backgroundColor: pageWhite,
          surfaceTintColor: pageWhite,
          elevation: 0,
        ),
        useMaterial3: true,
      ),
      home: const TomatoHomePage(),
    );
  }
}

