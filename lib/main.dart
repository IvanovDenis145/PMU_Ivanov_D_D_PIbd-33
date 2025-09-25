import 'package:flutter/material.dart';

enum AchievementType {
  bronze,
  silver,
  gold,
}

// Класс для достижений
class Achievement {
  final String title;
  final AchievementType type;
  bool isUnlocked;

  Achievement({
    required this.title,
    required this.type,
    this.isUnlocked = false,
  });

  Future<void> unlock() async {
    await Future.delayed(Duration(milliseconds: 1000)); // Future
    isUnlocked = true;
  }
}

class GameManager<T> {
  final List<T> items; // Generics (List<>)

  GameManager(this.items);

  // Метод с loop для обработки элементов
  void processItems(void Function(T) action) {
    for (var item in items) { // Loop
      action(item); // Anonymous function
    }
  }
}

// Extension для AchievementType
extension AchievementTypeExtension on AchievementType {
  String get displayName {
    switch (this) {
      case AchievementType.bronze:
        return 'Бронза';
      case AchievementType.silver:
        return 'Серебро';
      case AchievementType.gold:
        return 'Золото';
    }
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amberAccent),
      ),
      home: const MyHomePage(title: 'Иванов Д. А. ПИбд-33'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  late GameManager<Achievement> achievementManager; // Generics

  @override
  void initState() {
    super.initState();

    // Создаем список достижений
    final achievements = [
      Achievement(title: "Первые шаги", type: AchievementType.bronze),
      Achievement(title: "Ветеран", type: AchievementType.silver),
      Achievement(title: "Легенда", type: AchievementType.gold),
    ];

    achievementManager = GameManager<Achievement>(achievements); // Generics
  }

  void _incrementCounter() {
    setState(() {
      _counter++;

      // Anonymous function для разблокировки достижений
      achievementManager.processItems((achievement) async { // Anonymous function
        if (!achievement.isUnlocked && _counter >= 10) {
          await achievement.unlock(); // Future
          setState(() {});
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('Количество нажатий:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            for (var achievement in achievementManager.items) // Loop
              Card(
                child: ListTile(
                  title: Text(achievement.title),
                  subtitle: Text(achievement.type.displayName), // Extension
                  trailing: Icon(
                    achievement.isUnlocked ? Icons.lock_open : Icons.lock,
                  ),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
