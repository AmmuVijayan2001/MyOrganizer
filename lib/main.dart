import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:remindmytodo/src/screens/expenses/expenses.dart';
import 'package:remindmytodo/src/screens/profile/profile.dart';
import 'package:remindmytodo/src/screens/reminders/reminders.dart';
import 'package:remindmytodo/src/screens/todo/todo_home.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter(); // Initialize Hive
  await Hive.openBox('todosBox');
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MainScreen());
  }
}

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;

  final screens = [
    TodoHomeScreen(),
    ReminderHomeScreen(),
    ExpenseHomeScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list, color: Colors.blue),
            label: "To-Do",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.alarm, color: Colors.blue),
            label: "Reminders",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.money, color: Colors.blue),
            label: "Expenses",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: Colors.blue),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
