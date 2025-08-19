import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../util/dialog_box.dart';
import '../util/todo_tile.dart';


class Homepage extends StatefulWidget {
   Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();

}

class _HomepageState extends State<Homepage> {
  final _controller=TextEditingController();
  List toDoList=[
    ["Make Tutorial ",false],
    ["Do exercise",false],
  ];
  //check box  was tapped
  void checkBoxChanged(bool? value,int index){
setState(() {
  toDoList[index][1] =!toDoList[index][1];
});
  }
  void  saveNewTask(){
setState(() {
  toDoList.add([_controller.text,false]);
  _controller.clear();
});
Navigator.of(context).pop();
  }
  // create new task
  void createNewTask(){
    showDialog(context: context,
        builder: (context)
        {
       return DialogBox(
         controller:_controller ,
         onSave: saveNewTask,
         onCancel: ()=>Navigator.of(context).pop(),
       );
    });
  }
  void deleteTask(int index){
setState(() {
  toDoList.removeAt(index);
});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        title: Text('ToDo'),
        centerTitle: true,
        backgroundColor: Colors.yellow,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(onPressed:createNewTask,
          child: Icon(Icons.add),
      ),

      body: ListView.builder(
        itemCount: toDoList.length,
        itemBuilder: (context,index){
          return TodoTile(
              taskCompleted: toDoList[index][1],
              taskname: toDoList[index][0],
              onChanged: (value)=> checkBoxChanged(value,index),
            deleteFunction:(context)=>deleteTask(index),
          );
        },


      ),
    );
  }
}
