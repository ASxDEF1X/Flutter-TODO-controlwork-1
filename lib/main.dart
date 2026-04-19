import 'package:flutter/material.dart';
import 'game_screen.dart';

void main() => runApp(const MemoryApp());

class MemoryApp extends StatelessWidget {
  const MemoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFE5E5E5),
        body: Center(
          child: GameScreen(),
        ),
      ),
    );
  }
}