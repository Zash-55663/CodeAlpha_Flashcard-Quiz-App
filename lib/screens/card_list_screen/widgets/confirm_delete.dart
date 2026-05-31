import 'package:flashcard_app/providers/flash_card_provider.dart';
import 'package:flashcard_app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ConfirmDelete extends StatelessWidget {
  final FlashCardProvider provider;
  final String id;

  const ConfirmDelete({super.key, required this.provider, required this.id});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }

  void show(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Delete Card?',
            style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.w700)),
        content: Text('This card will be permanently removed.',
            style: GoogleFonts.lato(color: AppTheme.textMid)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text('Cancel',
                style: GoogleFonts.lato(color: AppTheme.textMid)),
          ),
          TextButton(
            onPressed: () {
              provider.deleteCard(id);
              Navigator.of(ctx).pop();
            },
            child: Text('Delete',
                style: GoogleFonts.lato(
                    color: Colors.red.shade600, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}
