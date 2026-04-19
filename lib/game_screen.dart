import 'package:flutter/material.dart';
import 'card_model.dart';
import 'memory_card_widget.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<CardModel> cards;
  int errors = 0;
  final int maxErrors = 2;
  List<int> selectedIndices = [];
  String statusMessage = "";
  bool isSuccess = false;

  @override
  void initState() {
    super.initState();
    _resetGame();
  }

  void _resetGame() {
    setState(() {
      cards = [
        CardModel(colorName: "blue"),
        CardModel(colorName: "red"),
        CardModel(colorName: "blue"),
        CardModel(colorName: "red"),
      ]..shuffle();
      errors = 0;
      selectedIndices = [];
      statusMessage = "";
    });
  }

  void _handleTap(int index) {
    if (cards[index].isRevealed || cards[index].isMatched || selectedIndices.length >= 2 || errors >= maxErrors) return;

    setState(() {
      cards[index].isRevealed = true;
      selectedIndices.add(index);
    });

    if (selectedIndices.length == 2) {
      _checkMatch();
    }
  }

  void _checkMatch() {
    final first = selectedIndices[0];
    final second = selectedIndices[1];

    if (cards[first].colorName == cards[second].colorName) {
      setState(() {
        cards[first].isMatched = true;
        cards[second].isMatched = true;
        statusMessage = "✅ Успешно! Ищи следующую пару.";
        isSuccess = true;
        selectedIndices = [];
      });
    } else {
      setState(() {
        errors++;
        isSuccess = false;
        statusMessage = errors >= maxErrors 
            ? "❌ У вас не осталось попыток" 
            : "❌ Не совпадает! Осталась ${maxErrors - errors} попытка.";
      });

      if (errors < maxErrors) {
        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) {
            setState(() {
              cards[first].isRevealed = false;
              cards[second].isRevealed = false;
              selectedIndices = [];
            });
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F2EE),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("Найти пару 🎯", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          const Text("Нажми на два прямоугольника одного цвета", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 20),
          
          // Счетчик
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Text("Ошибок: $errors / $maxErrors", style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          
          const SizedBox(height: 24),
          
          // Сетка
          GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, 
              crossAxisSpacing: 12, 
              mainAxisSpacing: 12, 
              childAspectRatio: 1.4
            ),
            itemCount: cards.length,
            itemBuilder: (context, index) => MemoryCardWidget(
              card: cards[index],
              onTap: () => _handleTap(index),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Инфо-панель
          AnimatedOpacity(
            opacity: statusMessage.isEmpty ? 0 : 1,
            duration: const Duration(milliseconds: 200),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isSuccess ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(statusMessage, textAlign: TextAlign.center, style: TextStyle(color: isSuccess ? Colors.green[800] : Colors.red[800], fontWeight: FontWeight.w600)),
            ),
          ),
          
          if (errors >= maxErrors)
            TextButton(onPressed: _resetGame, child: const Text("Попробовать снова"))
        ],
      ),
    );
  }
}