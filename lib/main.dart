// todo apk
import "package:flutter/material.dart";

void main(){
  runApp(
    const TodoApp()
  );
}

class TodoApp extends StatefulWidget{
  const TodoApp({Key? key}): super(key: key);
  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp>{
  List<String> todos = [];
  final TextEditingController _controller = TextEditingController();
  void remove(String todo){
    setState((){
        todos.remove(todo);
    });
  }
  void add(){
    if (_controller.text.isNotEmpty){
      setState((){
        todos.add(_controller.text);
        _controller.clear();
      });
    }  
  }
  Widget build(BuildContext context){
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("todoApp"),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: "saisir une tâche",
                  labelText: "tâche",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: (){
                  add();
                },
                child: Text(
                  "ajouter"
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: todos.length,
                  itemBuilder: (context, i){
                    return Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        children: [
                          Text(todos[i]),
                          SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: (){
                              remove(todos[i]);
                            },
                            child: 
                              const Icon(
                                Icons.delete,
                                color: Colors.red,
                              )
                          ),
                          
                        ]
                      )
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}