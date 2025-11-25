import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:remindmytodo/src/screens/todo/todo.dart';
import 'package:remindmytodo/src/screens/todo/todo_detail.dart';

class TodoHomeScreen extends StatefulWidget {
  @override
  _TodoHomeScreenState createState() => _TodoHomeScreenState();
}

class _TodoHomeScreenState extends State<TodoHomeScreen> {
  late Box todosBox;

  @override
  void initState() {
    super.initState();
    todosBox = Hive.box('todosBox');
  }

  // Corrected getter
  Map<String, List<Map<String, dynamic>>> get todosByDate {
    final raw = todosBox.toMap();
    return raw.map((key, value) {
      final date = key.toString();
      final items =
          (value as List).map((e) => Map<String, dynamic>.from(e)).toList();
      return MapEntry(date, items);
    });
  }

  void saveTodos(String date, List<Map<String, dynamic>> items) {
    todosBox.put(date, items);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "To-Do List",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: Icon(Icons.add, size: 28, color: Colors.blue),
                  onPressed: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => TodoListScreen()),
                    );

                    if (result != null) {
                      saveTodos(result['date'], result['items']);
                    }
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child:
                todosByDate.isEmpty
                    ? Center(
                      child: Text(
                        "No To-Do lists yet",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                    : ListView(
                      children:
                          todosByDate.entries.map((entry) {
                            return Card(
                              margin: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              child: ListTile(
                                title: Text(
                                  entry.key,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                subtitle: Text("${entry.value.length} tasks"),
                                trailing: Icon(Icons.arrow_forward),
                                onTap: () async {
                                  final updatedList = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (_) => TodoDetailsScreen(
                                            date: entry.key,
                                            tasks: entry.value,
                                          ),
                                    ),
                                  );

                                  if (updatedList != null) {
                                    saveTodos(entry.key, updatedList);
                                  }
                                },
                              ),
                            );
                          }).toList(),
                    ),
          ),
        ],
      ),
    );
  }
}
