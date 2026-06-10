import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/reward_model.dart';
import 'screens/home_screen.dart';
import 'utils/app_config.dart';

export 'utils/app_config.dart' show isTestingMode;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RewardModel()),
      ],
      child: const SproutQuestApp(),
    ),
  );
}

class SproutQuestApp extends StatelessWidget {
  const SproutQuestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SproutQuest',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          primary: Colors.green.shade500,
          secondary: Colors.amber.shade500,
          background: Colors.green.shade50,
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontFamily: 'Comic Sans MS', fontWeight: FontWeight.bold),
          titleLarge: TextStyle(fontFamily: 'Comic Sans MS', fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(fontFamily: 'Comic Sans MS', fontWeight: FontWeight.normal),
          bodyMedium: TextStyle(fontFamily: 'Comic Sans MS', fontWeight: FontWeight.normal),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        dialogTheme: DialogThemeData(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
