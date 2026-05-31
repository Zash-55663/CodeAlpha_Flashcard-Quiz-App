import 'package:flashcard_app/providers/flash_card_provider.dart';
import 'package:flashcard_app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'widgets/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: Consumer<FlashCardProvider>(
        builder: (context, provider, _) {
          return CustomScrollView(
            slivers: [
              buildAppBar(context, provider),
              SliverToBoxAdapter(
                child: provider.isEmpty
                    ? buildEmptyState(context)
                    : buildQuizArea(context, provider),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showAddCard(context),
        icon: const Icon(Icons.add_rounded),
        label: Text('Add Card',
            style: GoogleFonts.lato(fontWeight: FontWeight.w700)),
        backgroundColor: AppTheme.accent,
        foregroundColor: Colors.white,
      ),
    );
  }
}
