import 'package:flutter/material.dart';
import 'package:notes_app/data/local/dbhelper.dart';
import 'package:notes_app/widgets/custombutton.dart';
import 'package:path/path.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHomePage(title: 'Notes App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<StatefulWidget> createState() => _MyHomePage();
}

class _MyHomePage extends State<MyHomePage> {
  DbHelper? db;
  TextEditingController titleC = TextEditingController();
  TextEditingController disC = TextEditingController();

  List<Map<String, dynamic>> allNotes = [];

  @override
  void initState() {
    db = DbHelper.getInstance;
    super.initState();
    getAllNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Notes App"),
      ),
      body:
          allNotes.isNotEmpty
              ? ListView.builder(
                itemCount: allNotes.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Text("${index + 1}"),
                    title: Text(allNotes[index][db!.COLUMN_TITLE]!),
                    subtitle: Text(allNotes[index][db!.COLUMN_DIS]!),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () {
                            titleC.text = allNotes[index][db!.COLUMN_TITLE];
                            disC.text = allNotes[index][db!.COLUMN_DIS];
                            showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return bottomSheetWidget(
                                  c: context,
                                  flag: true,
                                  id: allNotes[index][db!.COLUMN_SNO],
                                );
                              },
                            );
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () async {
                            print(
                              "Delete button click =====${allNotes[index][db!.COLUMN_SNO]}",
                            );
                            db!.deleteData(id: allNotes[index][db!.COLUMN_SNO]);
                            getAllNotes();
                          },
                        ),
                      ],
                    ),
                  );
                },
              )
              : Center(child: Text("No Notes")),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          titleC.clear();
          disC.clear();
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return bottomSheetWidget(c: context);
            },
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }

  Widget bottomSheetWidget({
    required BuildContext c,
    bool flag = false,
    int id = 0,
  }) {
    return Container(
      padding: EdgeInsets.all(15),
      child: Column(
        children: [
          Text(
            flag ? "Update Notes Data" : "Add Notes Data",
            style: TextStyle(
              fontSize: 18,
              color: Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          TextField(
            controller: titleC,
            decoration: InputDecoration(
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              hintText: "Enter Note Title ",
              label: Text("Title"),
            ),
          ),
          SizedBox(height: 15),
          TextField(
            controller: disC,
            decoration: InputDecoration(
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              hintText: "Enter Discretion ",
              label: Text("Discretion"),
            ),
            maxLines: 5,
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    var title = titleC.text.toString();
                    var dis = disC.text.toString();

                    if (title.isNotEmpty && dis.isNotEmpty) {
                      print("flag ==$flag id.... = $id");
                      if (flag) {
                        print("update--------------------");
                        db!.updateData(ntitle: title, ndis: dis, id: id);
                      } else {
                        print("new add--------------------");
                        db!.addData(title: title, dis: dis);
                      }

                      Navigator.pop(c);
                      titleC.clear();
                      disC.clear();
                      getAllNotes();
                      setState(() {});
                    }
                  },
                  child: Text(flag ? "Update Note" : "Add Note"),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(c);
                  },
                  child: Text("Cancel"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void getAllNotes() async {
    allNotes = await db!.getAllData();
    setState(() {});
  }
}
