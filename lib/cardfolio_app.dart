import 'dart:math' as math;

import 'package:flutter/material.dart';

part 'cardfolio_models.dart';
part 'card_directory_page.dart';
part 'cardfolio_widgets.dart';

const _ink = Color(0xFF1E302C);
const _green = Color(0xFF1E574A);
const _lime = Color(0xFFD8EE75);
const _paper = Color(0xFFF6F6F1);
const _muted = Color(0xFF7C8782);

class CardfolioApp extends StatelessWidget {
  const CardfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cardfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: _paper,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _green,
          primary: _green,
          surface: _paper,
        ),
        fontFamily: 'Roboto',
      ),
      home: const CardDirectoryPage(),
    );
  }
}
