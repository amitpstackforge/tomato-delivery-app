import 'package:flutter/material.dart';

import 'widgets/voice_search_bar.dart';

void main() {
  runApp(const TomatoApp());
}

class TomatoApp extends StatelessWidget {
  const TomatoApp({super.key});

  @override
  Widget build(BuildContext context) {
    const tomatoRed = Color(0xFFE14B3B);
    const leafGreen = Color(0xFF2E7D32);
    const cream = Color(0xFFFFF8F3);

    return MaterialApp(
      title: 'Tomato',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: tomatoRed,
          primary: tomatoRed,
          secondary: leafGreen,
          surface: cream,
        ),
        scaffoldBackgroundColor: cream,
        useMaterial3: true,
      ),
      home: const TomatoHomePage(),
    );
  }
}

class TomatoHomePage extends StatelessWidget {
  const TomatoHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: VoiceSearchBar(
          onMicPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Voice search will start from here.'),
              ),
            );
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'A fresh Flutter starter app is ready.',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 20),
              Text(
                'Start building your mobile experience from here.',
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.eco_outlined),
                label: const Text('Grow Tomato'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
