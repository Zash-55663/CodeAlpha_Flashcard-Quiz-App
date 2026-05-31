import 'package:flashcard_app/screens/widgets/add_edit_card_sheet.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../providers/flash_card_provider.dart';
import '../../theme/theme.dart';
import 'widget.dart';

class CardListScreen extends StatelessWidget {
  const CardListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('All Cards'),
        backgroundColor: AppTheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Consumer<FlashCardProvider>(
        builder: (context, provider, _) {
          if (provider.isEmpty) {
            return const EmptyCardsView();
          }

          // Group by category
          final groupedCards = <String, List<int>>{};
          for (int i = 0; i < provider.cards.length; i++) {
            final card = provider.cards[i];
            groupedCards.putIfAbsent(card.category, () => []).add(i);
          }

          return ListView.builder(
            itemCount: groupedCards.length,
            itemBuilder: (context, index) {
              final category = groupedCards.keys.toList()[index];
              final indices = groupedCards[category]!;
              return CategoryGroupSection(
                category: category,
                indices: indices,
                provider: provider,
                isFirstCategory: index == 0,
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => const AddEditCardSheet(),
        ),
        icon: const Icon(Icons.add_rounded),
        label: Text('Add Card',
            style: GoogleFonts.lato(fontWeight: FontWeight.w700)),
        backgroundColor: AppTheme.accent,
        foregroundColor: Colors.white,
      ),
    );
  }
}
