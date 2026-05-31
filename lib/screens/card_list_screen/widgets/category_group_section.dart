import 'package:flashcard_app/screens/card_list_screen/widgets/card_tile.dart';
import 'package:flashcard_app/screens/card_list_screen/widgets/confirm_delete.dart';
import 'package:flashcard_app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../providers/flash_card_provider.dart';
// Make sure this path matches where your AddEditCardSheet file is actually located:
import '../../widgets/add_edit_card_sheet.dart';

class CategoryGroupSection extends StatelessWidget {
  final String category;
  final List<int> indices;
  final FlashCardProvider provider;
  final bool isFirstCategory;

  const CategoryGroupSection({
    super.key,
    required this.category,
    required this.indices,
    required this.provider,
    required this.isFirstCategory,
  });

  @override
  Widget build(BuildContext context) {
    final catColor = AppTheme.getCategoryColor(category);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!isFirstCategory) const SizedBox(height: 8),
        // Category header
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
          child: Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: catColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                category,
                style: GoogleFonts.lato(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: catColor,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${indices.length} card${indices.length > 1 ? 's' : ''}',
                style: GoogleFonts.lato(
                  fontSize: 12,
                  color: AppTheme.textLight,
                ),
              ),
            ],
          ),
        ),
        ...indices.map((cardIdx) {
          final card = provider.cards[cardIdx];
          return CardTile(
            question: card.question,
            answer: card.answer,
            isCurrentCard: cardIdx == provider.currentIndex,
            onTap: () {
              provider.goToCard(cardIdx);
              Navigator.of(context).pop();
            },
            onEdit: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (_) => AddEditCardSheet(card: card),
            ),
            onDelete: () => ConfirmDelete(
              provider: provider,
              id: card.id,
            ).show(context),
          );
        }),
      ],
    );
  }
}
