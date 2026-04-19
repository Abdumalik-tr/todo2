import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:todo2/model/todo_model.dart';
import 'package:todo2/ui/widget/color.dart';

class AddTodoPage extends StatefulWidget {
  const AddTodoPage({Key? key, this.todoModel}) : super(key: key);

  final TodoModel? todoModel;

  @override
  State<AddTodoPage> createState() => _AddTodoPageState();
}

class _AddTodoPageState extends State<AddTodoPage> {
  XFile? image;
  int? date;
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();

  @override
  void initState() {
    super.initState();
    titleController.text = widget.todoModel?.title ?? '';
    descController.text = widget.todoModel?.description ?? '';
    date = widget.todoModel?.date;
    if (widget.todoModel?.image != null) {
      image = XFile(widget.todoModel!.image!);
    } 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffEAEAEA),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: InkWell(
                onTap: () {
                  ImagePicker().pickImage(source: ImageSource.camera).then((
                    img,
                  ) {
                    if (img != null) {
                      setState(() {
                        image = img;
                      });
                    }
                  });
                },
                child: Container(
                  width: double.infinity,
                  height: 311,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: image == null
                      ? Icon(Icons.image, size: 60)
                      : Image.file(
                          File(image!.path),
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: 311,
                        ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 40, right: 40, top: 11),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextField(
                controller: titleController,
                decoration: InputDecoration(
                  hintText: 'title',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.only(left: 13),
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 40, right: 40, top: 11),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextField(
                controller: descController,
                decoration: InputDecoration(
                  hintText: 'description',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.only(left: 13),
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                showDatePicker(
                  context: context,
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2050),
                ).then((date) {
                  if (date != null) {
                    setState(() {
                      this.date = date.millisecondsSinceEpoch;
                    });
                  }
                });
              },
              child: Container(
                width: double.infinity,
                margin: EdgeInsets.only(left: 40, right: 40, top: 11),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                padding: EdgeInsets.all(10),
                child: Text(
                  date == null
                      ? 'Date'
                      : DateFormat(
                          'dd/MM/yyyy',
                        ).format(DateTime.fromMillisecondsSinceEpoch(date!)),
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                TodoModel todoModel = TodoModel(
                  date: date,
                  description: descController.text,
                  image: image?.path,
                  title: titleController.text,
                );
                Navigator.pop(context, todoModel);
              },
              child: Container(
                margin: EdgeInsets.only(left: 40, right: 40, top: 11),
                height: 50,
                decoration: BoxDecoration(
                  color: AppColor.yellow,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Text(
                  style: TextStyle(fontSize: 16),
                  widget.todoModel != null ? 'Edit' : 'Add',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
