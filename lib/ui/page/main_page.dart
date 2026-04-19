import 'package:flutter/material.dart';
import 'package:todo2/model/todo_model.dart';
import 'package:todo2/ui/page/add_todo_page.dart';
import 'package:todo2/ui/widget/todo_card.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  List<TodoModel> todos = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffEAEAEA),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: todos.isNotEmpty? ListView.builder(
                itemCount: todos.length,
                itemBuilder: (context, index) {
                  return TodoCard(
                    todo: todos[index],
                    edit: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              AddTodoPage(todoModel: todos[index]),
                        ),
                      ).then((todo) {
                        if (todo != null) {
                          setState(() {
                            todos[index] = todo;
                          });
                        }
                      });
                    },
                    delete: () {
                      setState(() {
                        todos.removeAt(index);
                      });
                    },
                  );
                },
              ) : Center(child: Text('Empty'))
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddTodoPage()),
          ).then((todo) {
            if (todo != null) {
              setState(() {
                todos.add(todo);
              });
            }
          });
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
