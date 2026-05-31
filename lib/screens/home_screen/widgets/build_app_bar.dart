import 'package:flashcard_app/providers/flash_card_provider.dart';
import 'package:flashcard_app/screens/card_list_screen/card_list_screen.dart';
import 'package:flashcard_app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

SliverAppBar buildAppBar(BuildContext context, FlashCardProvider provider) {
  return SliverAppBar(
    backgroundColor: AppTheme.primary,
    expandedHeight: 120,
    pinned: true,
    flexibleSpace: FlexibleSpaceBar(
      titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
      title: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'FlashCards',
            style: GoogleFonts.playfairDisplay(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (!provider.isEmpty)
            Text(
              '${provider.totalCards} cards',
              style: GoogleFonts.lato(
                color: Colors.white.withValues(alpha: 0.65),
                fontSize: 11,
              ),
            ),
        ],
      ),
      background: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppTheme.primary, AppTheme.secondary],
          ),
        ),
      ),
    ),
    actions: [
      if (!provider.isEmpty)
        IconButton(
          icon: const Icon(Icons.shuffle_rounded, color: Colors.white),
          tooltip: 'Shuffle',
          onPressed: provider.shuffle,
        ),
      IconButton(
        icon: const Icon(Icons.list_rounded, color: Colors.white),
        tooltip: 'All Cards',
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CardListScreen()),
        ),
      ),
    ],
  );
}
