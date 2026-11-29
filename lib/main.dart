
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/bookmark_provider.dart';
import 'screens/login_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => BookmarkProvider(),
      child: const NewsReaderApp(),
    ),
  );
}

class NewsReaderApp extends StatelessWidget {
  const NewsReaderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News Reader',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
        ),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}
