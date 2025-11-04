import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:practice/data/local/dbhelper.dart';

class NotesScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _notesscreen();
}

class _notesscreen extends State<NotesScreen> {

  List<Map<String,dynamic>> allNotes = [];
  DBHelper? db ;

  @override
  void initState() {
    db = DBHelper.getInstance;
    getNotes();
  }

  void getNotes(){
    // allNotes = db?.getAllData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notes"),
      ),
      body: ListTile(
        leading: Text("1"),
        title: Text("Title"),
        subtitle: Text("SubTitle"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
    );
  }
}
