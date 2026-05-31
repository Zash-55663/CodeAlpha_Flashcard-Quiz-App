import 'dart:convert';

class FlashCard {
  final String id;
  final String question;
  final String answer;
  final String category;

  FlashCard({
    required this.id,
    required this.question,
    required this.answer,
    this.category = 'General',
  });

  FlashCard copyWith({
    String? id,
    String? question,
    String? answer,
    String? category,
  }) {
    return FlashCard(
      id: id ?? this.id,
      question: question ?? this.question,
      answer: answer ?? this.answer,
      category: category ?? this.category,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'question': question,
      'answer': answer,
      'category': category,
    };
  }

  factory FlashCard.fromMap(Map<String, dynamic> map) {
    return FlashCard(
      id: map['id'] ?? '',
      question: map['question'] ?? '',
      answer: map['answer'] ?? '',
      category: map['category'] ?? 'General',
    );
  }

  String toJson() => json.encode(toMap());

  factory FlashCard.fromJson(String source) =>
      FlashCard.fromMap(json.decode(source));
}
