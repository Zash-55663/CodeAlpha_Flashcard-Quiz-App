import 'package:flashcard_app/providers/flash_card_provider.dart';
import 'package:flashcard_app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void showDeleteConfirm(BuildContext context, FlashCardProvider provider) {
  final card = provider.currentCard;
  if (card == null) return;

  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(
        'Delete Card?',
        style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.w700),
      ),
      content: Text(
        'This card will be permanently removed.',
        style: GoogleFonts.lato(color: AppTheme.textMid),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child:
              Text('Cancel', style: GoogleFonts.lato(color: AppTheme.textMid)),
        ),
        TextButton(
          onPressed: () {
            provider.deleteCard(card.id);
            Navigator.of(ctx).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Card deleted', style: GoogleFonts.lato()),
                backgroundColor: Colors.red.shade600,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
            );
          },
          child: Text('Delete',
              style: GoogleFonts.lato(
                  color: Colors.red.shade600, fontWeight: FontWeight.w700)),
        ),
      ],
    ),
  );
}
