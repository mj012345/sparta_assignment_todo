import 'package:flutter/material.dart';
import 'package:sparta_assignment_memo/main.dart';

class AddTodo extends StatefulWidget {
  const AddTodo({super.key});

  @override
  State<AddTodo> createState() => _AddTodoState();
}

class _AddTodoState extends State<AddTodo> {
  TextEditingController controllerTitle = TextEditingController();
  TextEditingController controllerDesc = TextEditingController();

  void check(String title, String desc) {
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('타이틀을 넣어주세요.'),
          duration: Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    } else {
      ToDoEntity obj = ToDoEntity();
      obj.title = title;
      obj.description = desc;
      listTodoEntity.add(obj);
    }
    //## 이전 페이지로 이동
    Navigator.pop(context);
  }

  @override
  void initState() {
    super.initState();
    controllerTitle.text = "";
    controllerDesc.text = "";
  }

  @override
  void dispose() {
    controllerTitle.dispose();
    controllerDesc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("add page"),
        actions: [
          ElevatedButton(
            onPressed: () {
              // ## 텍스트필드값 출력
              String title = controllerTitle.text.toString();
              String desc = controllerDesc.text.toString();

              check(title, desc);
            },
            child: Text("저장"),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            TextField(
              controller: controllerTitle,
              decoration: InputDecoration(
                border: OutlineInputBorder(), // 기본 테두리
                hintText: '타이틀을 입력하세요', // 플레이스홀더
              ),
              maxLines: 1,
            ),
            SizedBox(height: 10),
            TextField(
              controller: controllerDesc,
              decoration: InputDecoration(
                border: OutlineInputBorder(), // 기본 테두리
                hintText: '내용을 입력하세요', // 플레이스홀더
              ),
              maxLines: 10,
            ),
          ],
        ),
      ),
    );
  }
}
