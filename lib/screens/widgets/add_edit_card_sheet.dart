import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../models/flash_card.dart';
import '../../providers/flash_card_provider.dart';
import '../../theme/theme.dart';

class AddEditCardSheet extends StatefulWidget {
  final FlashCard? card;

  const AddEditCardSheet({super.key, this.card});

  @override
  State<AddEditCardSheet> createState() => _AddEditCardSheetState();
}

class _AddEditCardSheetState extends State<AddEditCardSheet> {
  late TextEditingController _questionController;
  late TextEditingController _answerController;
  late String _selectedCategory;
  final _formKey = GlobalKey<FormState>();

  final List<String> _categories = [
    'General',
    'Biology',
    'Physics',
    'Mathematics',
    'Literature',
    'History',
    'Chemistry',
    'Geography',
  ];

  bool get _isEditing => widget.card != null;

  @override
  void initState() {
    super.initState();
    _questionController =
        TextEditingController(text: widget.card?.question ?? '');
    _answerController = TextEditingController(text: widget.card?.answer ?? '');
    _selectedCategory = widget.card?.category ?? 'General';
  }

  @override
  void dispose() {
    _questionController.dispose();
    _answerController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final provider = context.read<FlashCardProvider>();
      if (_isEditing) {
        provider.editCard(
          widget.card!.id,
          _questionController.text.trim(),
          _answerController.text.trim(),
          _selectedCategory,
        );
      } else {
        provider.addCard(
          _questionController.text.trim(),
          _answerController.text.trim(),
          _selectedCategory,
        );
      }
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing ? 'Card updated!' : 'Card added!',
            style: GoogleFonts.lato(),
          ),
          backgroundColor: AppTheme.success,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      maxChildSize: 0.95,
      minChildSize: 0.5,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header
                        Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: _isEditing
                                    ? AppTheme.secondary.withValues(alpha: 0.1)
                                    : AppTheme.accent.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                _isEditing
                                    ? Icons.edit_rounded
                                    : Icons.add_rounded,
                                color: _isEditing
                                    ? AppTheme.secondary
                                    : AppTheme.accent,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Text(
                              _isEditing ? 'Edit Card' : 'New Flashcard',
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textDark,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),

                        // Category
                        Text(
                          'Category',
                          style: GoogleFonts.lato(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textMid,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _categories.map((cat) {
                            final isSelected = _selectedCategory == cat;
                            final color = AppTheme.getCategoryColor(cat);
                            return GestureDetector(
                              onTap: () =>
                                  setState(() => _selectedCategory = cat),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 7),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? color
                                      : color.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: isSelected
                                        ? color
                                        : color.withValues(alpha: 0.3),
                                    width: 1.5,
                                  ),
                                ),
                                child: Text(
                                  cat,
                                  style: GoogleFonts.lato(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: isSelected ? Colors.white : color,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 28),

                        // Question
                        Text(
                          'Question',
                          style: GoogleFonts.lato(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textMid,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _questionController,
                          maxLines: 3,
                          style: GoogleFonts.lato(
                            color: AppTheme.textDark,
                            fontSize: 15,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Enter your question here...',
                            hintStyle:
                                GoogleFonts.lato(color: AppTheme.textLight),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter a question';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),

                        // Answer
                        Text(
                          'Answer',
                          style: GoogleFonts.lato(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textMid,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _answerController,
                          maxLines: 5,
                          style: GoogleFonts.lato(
                            color: AppTheme.textDark,
                            fontSize: 15,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Enter the answer here...',
                            hintStyle:
                                GoogleFonts.lato(color: AppTheme.textLight),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter an answer';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 32),

                        // Buttons
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text('Cancel'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _save,
                                child: Text(
                                    _isEditing ? 'Save Changes' : 'Add Card'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
