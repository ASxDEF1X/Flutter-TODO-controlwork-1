import 'package:flutter/material.dart';
import 'card_model.dart';

class MemoryCardWidget extends StatelessWidget {
  final CardModel card;
  final VoidCallback onTap;

  const MemoryCardWidget({
    super.key, 
    required this.card, 
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    final bool isShown = card.isRevealed || card.isMatched;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: isShown ? card.color : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isShown ? Colors.transparent : Colors.grey.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: isShown
            ? Center(
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.25),
                  ),
                ),
              )
            : null,
      ),
    );
  }
}