import 'package:flashcard_app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EmptyCardsView extends StatelessWidget {
  const EmptyCardsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.layers_clear_rounded,
              size: 56, color: AppTheme.textLight),
          const SizedBox(height: 16),
          Text(
            'No cards yet',
            style: GoogleFonts.playfairDisplay(
                fontSize: 20, color: AppTheme.textDark),
          ),
        ],
      ),
    );
  }
}
