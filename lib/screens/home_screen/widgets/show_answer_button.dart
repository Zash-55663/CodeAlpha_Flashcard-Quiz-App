import 'package:flashcard_app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShowAnswerButton extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onTap;

  const ShowAnswerButton(
      {super.key, required this.isVisible, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          gradient: isVisible
              ? const LinearGradient(
                  colors: [Color(0xFF4A5568), Color(0xFF2D3748)])
              : const LinearGradient(
                  colors: [AppTheme.accent, AppTheme.accentSoft]),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: (isVisible ? Colors.grey : AppTheme.accent)
                  .withValues(alpha: 0.25),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            isVisible ? 'Hide Answer' : 'Show Answer',
            style: GoogleFonts.lato(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
