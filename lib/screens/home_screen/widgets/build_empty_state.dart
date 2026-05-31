import 'package:flashcard_app/screens/home_screen/widgets/show_add_card.dart';
import 'package:flashcard_app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget buildEmptyState(BuildContext context) {
  return SizedBox(
    height: MediaQuery.of(context).size.height * 0.75,
    child: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(28),
            ),
            child: const Icon(
              Icons.layers_rounded,
              size: 48,
              color: AppTheme.primary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No flashcards yet',
            style: GoogleFonts.playfairDisplay(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Tap the button below to create\nyour first flashcard.',
            style: GoogleFonts.lato(
              fontSize: 15,
              color: AppTheme.textLight,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () => showAddCard(context),
            icon: const Icon(Icons.add_rounded),
            label: const Text('Create First Card'),
          ),
        ],
      ),
    ),
  );
}
