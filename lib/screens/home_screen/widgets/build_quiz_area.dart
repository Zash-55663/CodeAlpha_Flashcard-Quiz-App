import 'package:flashcard_app/providers/flash_card_provider.dart';
import 'package:flashcard_app/screens/home_screen/widgets/action_button.dart';
import 'package:flashcard_app/screens/home_screen/widgets/dot_indicator.dart';
import 'package:flashcard_app/screens/home_screen/widgets/quiz_nav_buttons.dart';
import 'package:flashcard_app/screens/home_screen/widgets/show_answer_button.dart';
import 'package:flashcard_app/screens/home_screen/widgets/show_delete_confirm.dart';
import 'package:flashcard_app/screens/widgets/add_edit_card_sheet.dart';
import 'package:flashcard_app/screens/widgets/flash_card_widget.dart';
import 'package:flashcard_app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget buildQuizArea(BuildContext context, FlashCardProvider provider) {
  final card = provider.currentCard!;

  return Padding(
    padding: const EdgeInsets.fromLTRB(20, 28, 20, 100),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Progress bar + counter
        Row(
          children: [
            Text(
              '${provider.currentIndex + 1}',
              style: GoogleFonts.playfairDisplay(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: AppTheme.textDark,
              ),
            ),
            Text(
              ' / ${provider.totalCards}',
              style: GoogleFonts.lato(
                fontSize: 18,
                color: AppTheme.textLight,
              ),
            ),
            const Spacer(),
            // Category badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: AppTheme.getCategoryColor(card.category)
                    .withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                card.category,
                style: GoogleFonts.lato(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.getCategoryColor(card.category),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Progress bar
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: (provider.currentIndex + 1) / provider.totalCards,
            backgroundColor: Colors.grey.shade200,
            color: AppTheme.accent,
            minHeight: 6,
          ),
        ),
        const SizedBox(height: 24),

        // Card
        FlashCardWidget(
          card: card,
          isAnswerVisible: provider.isAnswerVisible,
          onShowAnswer: provider.showAnswer,
          onHideAnswer: provider.hideAnswer,
        ),
        const SizedBox(height: 24),

        // Navigation buttons
        Row(
          children: [
            NavButton(
              icon: Icons.chevron_left_rounded,
              label: 'Prev',
              enabled: provider.currentIndex > 0,
              onTap: provider.previousCard,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ShowAnswerButton(
                isVisible: provider.isAnswerVisible,
                onTap: provider.isAnswerVisible
                    ? provider.hideAnswer
                    : provider.showAnswer,
              ),
            ),
            const SizedBox(width: 12),
            NavButton(
              icon: Icons.chevron_right_rounded,
              label: 'Next',
              enabled: provider.currentIndex < provider.totalCards - 1,
              onTap: provider.nextCard,
              iconFirst: false,
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Edit / Delete actions
        Row(
          children: [
            Expanded(
              child: ActionButton(
                icon: Icons.edit_rounded,
                label: 'Edit',
                color: AppTheme.secondary,
                onTap: () => showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) => AddEditCardSheet(card: card),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ActionButton(
                icon: Icons.delete_outline_rounded,
                label: 'Delete',
                color: Colors.red.shade600,
                onTap: () => showDeleteConfirm(context, provider),
              ),
            ),
          ],
        ),

        // Dot indicators
        if (provider.totalCards <= 20) ...[
          const SizedBox(height: 24),
          DotIndicator(
            total: provider.totalCards,
            current: provider.currentIndex,
            onTap: provider.goToCard,
          ),
        ],
      ],
    ),
  );
}
