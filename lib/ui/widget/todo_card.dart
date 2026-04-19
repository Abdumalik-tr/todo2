import 'package:flutter/material.dart';
import 'dart:io';
import 'package:todo2/model/todo_model.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

class TodoCard extends StatefulWidget {
  const TodoCard({
    super.key,
    required this.todo,
    required this.edit,
    required this.delete,
  });
  final TodoModel todo;
  final VoidCallback edit;
  final VoidCallback delete;

  @override
  State<TodoCard> createState() => _TodoCardState();
}

class _TodoCardState extends State<TodoCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12),
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          widget.todo.image != null
              ? Image.file(
                  File(widget.todo.image!),
                  width: 115,
                  height: 115,
                  fit: BoxFit.cover,
                )
              : Icon(Icons.image, size: 115),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(widget.todo.title),
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: InkWell(
                            onTap: () {
                              Share.share(
                                '${widget.todo.title}\n'
                                '${widget.todo.description}\n'
                                '${widget.todo.date != null ? DateFormat('dd/MM/yyyy').format(DateTime.fromMillisecondsSinceEpoch(widget.todo.date!)) : ''}',
                              );
                            },
                            child: Icon(Icons.share),
                          ),
                        ),
                        InkWell(
                          onTap: widget.edit,
                          child: Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: Icon(Icons.edit),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Text('Are you sure?'),
                                  actions: [
                                    ElevatedButton(
                                      onPressed: () {
                                        widget.delete();
                                        Navigator.pop(context);
                                      },
                                      child: Text('Delete'),
                                    ),
                                    ElevatedButton(onPressed: (){Navigator.pop(context);}, child: Text('Cancel'))
                                  ],
                                );
                              },
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: Icon(Icons.delete),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(widget.todo.description),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: widget.todo.date == null
                      ? SizedBox()
                      : Text(
                          DateFormat('dd/MM/yyyy').format(
                            DateTime.fromMillisecondsSinceEpoch(
                              widget.todo.date!,
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
