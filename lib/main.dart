import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/flash_card_provider.dart';
import 'screens/home_screen/home_screen.dart';
import 'theme/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FlashCardProvider(),
      child: MaterialApp(
        title: 'FlashCards',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme,
        home: const HomeScreen(),
      ),
    );
  }
}
