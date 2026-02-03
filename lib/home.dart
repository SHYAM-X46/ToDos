import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:to_do_list/main.dart';

void main() {
  runApp(const MyApp());
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
  }

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  List<String> todos = [];
  @override
  void initState() {
    super.initState();
    loadTodos(); //Read
  }
//CRUD FUNCTIONS 
  //Read _loadTodos from storage
  Future<void> loadTodos() async {
    final prefs = await SharedPreferences.getInstance();
    todos = prefs.getStringList('todos') ?? [];
    setState(() {});
  }
// CREATE – add new todo 
  Future<void> addTodo() async {
    if (_controller.text.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    todos.add(_controller.text);
    await prefs.setStringList('todos', todos);
    _controller.clear();
    setState(() {
      
    });
  }
  // UPDATE – edit existing todo 
  Future<void> updateTodo(int index) async { 
    final prefs = await SharedPreferences.getInstance(); 
    todos[index] = _controller.text; 
    await prefs.setStringList('todos', todos); 
    _controller.clear(); 
    setState(() {}); 
  } 
// DELETE – remove todo 
  Future<void> deleteTodo(int index) async { 
    final prefs = await SharedPreferences.getInstance(); 
    todos.removeAt(index); 
    await prefs.setStringList('todos', todos); 
    setState(() {}); 
  }
//UI HELPERS 
 void showEditDialog(int index) { 
    _controller.text = todos[index]; 
 
    showDialog( 
      context: context, 
      builder: (_) => AlertDialog( 
        title: const Text("Edit Todo"), 
        content: TextField(controller: _controller), 
        actions: [ 
          TextButton( 
            onPressed: () { 
              updateTodo(index); 
              Navigator.pop(context); 
            }, 
            child: const Text("Update"), 
          ), 
        ], 
      ), 
    ); 
  } 
  //UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple ToDo CRUD')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: 'Enter ToDo',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (_, index) => ListTile(
                title: Text(todos[index]),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () => showEditDialog(index),
                      icon: Icon(Icons.edit),
                    ),
                    IconButton(
                      onPressed: () => deleteTodo(index),
                      icon: Icon(Icons.delete),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: addTodo, child: Icon(Icons.add),),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
