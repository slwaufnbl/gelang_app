import 'package:flutter/material.dart';
import 'package:gelang_app/core/colors.dart';
import 'package:gelang_app/pages/landing_page.dart';

void main() {
  runApp(const GelangApp());
}

class GelangApp extends StatelessWidget {
  const GelangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gelang App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: kBg,
        colorScheme: ColorScheme.fromSeed(seedColor: kBrownMid),
      ),
      home: const LandingPage1(),
    );
  }
}