import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'type_selection_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CTP Seller',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const TypeSelectionScreen(),
    );
  }
}

