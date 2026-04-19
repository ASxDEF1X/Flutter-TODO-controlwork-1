import 'package:flutter/material.dart';

class CardModel {
  final String colorName;
  bool isRevealed;
  bool isMatched;

  CardModel({
    required this.colorName,
    this.isRevealed = false,
    this.isMatched = false,
  });

  // Удобный геттер для получения объекта Color из строки
  Color get color {
    switch (colorName) {
      case 'red': return const Color(0xFFC73D42);
      case 'blue': return const Color(0xFF1962B8);
      default: return Colors.grey;
    }
  }
}