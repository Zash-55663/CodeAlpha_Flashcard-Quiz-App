import 'package:flashcard_app/screens/widgets/add_edit_card_sheet.dart';
import 'package:flutter/material.dart';

void showAddCard(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const AddEditCardSheet(),
  );
}
