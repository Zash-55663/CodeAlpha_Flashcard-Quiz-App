import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/flash_card.dart';

class FlashCardProvider extends ChangeNotifier {
  List<FlashCard> _cards = [];
  int _currentIndex = 0;
  bool _isAnswerVisible = false;
  final _uuid = const Uuid();

  List<FlashCard> get cards => _cards;
  int get currentIndex => _currentIndex;
  bool get isAnswerVisible => _isAnswerVisible;
  bool get isEmpty => _cards.isEmpty;
  FlashCard? get currentCard =>
      _cards.isNotEmpty ? _cards[_currentIndex] : null;
  int get totalCards => _cards.length;

  FlashCardProvider() {
    _loadCards();
  }

  Future<void> _loadCards() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('flashcards');
    if (data != null) {
      final List<dynamic> list = json.decode(data);
      _cards = list.map((e) => FlashCard.fromMap(e)).toList();
    } else {
      _cards = _defaultCards();
    }
    notifyListeners();
  }

  Future<void> _saveCards() async {
    final prefs = await SharedPreferences.getInstance();
    final data = json.encode(_cards.map((e) => e.toMap()).toList());
    await prefs.setString('flashcards', data);
  }

  List<FlashCard> _defaultCards() {
    return [
      FlashCard(
        id: _uuid.v4(),
        question: 'What is the powerhouse of the cell?',
        answer:
            'The mitochondria is the powerhouse of the cell. It produces ATP through cellular respiration.',
        category: 'Biology',
      ),
      FlashCard(
        id: _uuid.v4(),
        question: 'What is Newton\'s Second Law of Motion?',
        answer:
            'Force equals mass times acceleration (F = ma). The acceleration of an object depends on its mass and the net force applied.',
        category: 'Physics',
      ),
      FlashCard(
        id: _uuid.v4(),
        question: 'What is the Pythagorean theorem?',
        answer:
            'In a right triangle, the square of the hypotenuse equals the sum of the squares of the other two sides: a² + b² = c²',
        category: 'Mathematics',
      ),
      FlashCard(
        id: _uuid.v4(),
        question: 'Who wrote "Romeo and Juliet"?',
        answer:
            'William Shakespeare wrote "Romeo and Juliet" around 1594–1596. It is one of his most famous tragic plays.',
        category: 'Literature',
      ),
      FlashCard(
        id: _uuid.v4(),
        question: 'What is photosynthesis?',
        answer:
            'Photosynthesis is the process by which plants convert sunlight, water, and CO₂ into glucose and oxygen using chlorophyll.',
        category: 'Biology',
      ),
    ];
  }

  void showAnswer() {
    _isAnswerVisible = true;
    notifyListeners();
  }

  void hideAnswer() {
    _isAnswerVisible = false;
    notifyListeners();
  }

  void nextCard() {
    if (_currentIndex < _cards.length - 1) {
      _currentIndex++;
      _isAnswerVisible = false;
      notifyListeners();
    }
  }

  void previousCard() {
    if (_currentIndex > 0) {
      _currentIndex--;
      _isAnswerVisible = false;
      notifyListeners();
    }
  }

  void goToCard(int index) {
    if (index >= 0 && index < _cards.length) {
      _currentIndex = index;
      _isAnswerVisible = false;
      notifyListeners();
    }
  }

  void addCard(String question, String answer, String category) {
    final card = FlashCard(
      id: _uuid.v4(),
      question: question,
      answer: answer,
      category: category,
    );
    _cards.add(card);
    _currentIndex = _cards.length - 1;
    _isAnswerVisible = false;
    _saveCards();
    notifyListeners();
  }

  void editCard(String id, String question, String answer, String category) {
    final index = _cards.indexWhere((c) => c.id == id);
    if (index != -1) {
      _cards[index] = _cards[index].copyWith(
        question: question,
        answer: answer,
        category: category,
      );
      _isAnswerVisible = false;
      _saveCards();
      notifyListeners();
    }
  }

  void deleteCard(String id) {
    final index = _cards.indexWhere((c) => c.id == id);
    if (index != -1) {
      _cards.removeAt(index);
      if (_currentIndex >= _cards.length && _currentIndex > 0) {
        _currentIndex = _cards.length - 1;
      }
      _isAnswerVisible = false;
      _saveCards();
      notifyListeners();
    }
  }

  void shuffle() {
    _cards.shuffle();
    _currentIndex = 0;
    _isAnswerVisible = false;
    notifyListeners();
  }

  List<String> get categories {
    return _cards.map((c) => c.category).toSet().toList()..sort();
  }
}
