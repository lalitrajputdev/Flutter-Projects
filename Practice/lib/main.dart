import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:practice/SplashScreen.dart';
import 'package:practice/widgets/custombutton.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        textTheme: TextTheme(
          headlineSmall: TextStyle(fontFamily: "myfont", color: Colors.brown),
        ),
        useMaterial3: true,
      ),
      home: SplashScreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var name = TextEditingController();
  var pass = TextEditingController();
  var time = DateTime.timestamp();

  var text1 = TextEditingController();
  var text2 = TextEditingController();
  var result = "";
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: Text(widget.title),
        ),
        body: Container(
          color: Colors.cyan.shade50,
          padding: EdgeInsets.only(left: 15, right: 15),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  controller: text1,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    hintText: "Enter first value",
                  ),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: text2,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(5))),
                    hintText: "Enter Second Value",
                  ),
                ),
                SizedBox(height: 15),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                        onPressed: () {
                          setState(() {
                            var sum = int.parse(text1.text.toString()) + int.parse(text2.text.toString());
                            result = "Sum is $sum";
                          });
                        },
                        child: Text("Addition ")),
                    ElevatedButton(
                        onPressed: () {
                          setState(() {
                            var sum = int.parse(text1.text.toString()) - int.parse(text2.text.toString());
                            result = "Sub is $sum";
                          });
                        },
                        child: Text("Subcription")),
                    ElevatedButton(
                        onPressed: () {
                          setState(() {
                            var sum = int.parse(text1.text.toString()) * int.parse(text2.text.toString());
                            result = "Multi is $sum";
                          });
                        },
                        child: Text("Mutiplication")),
                    ElevatedButton(
                        onPressed: () {
                          setState(() {
                            var sum = int.parse(text1.text.toString()) / int.parse(text2.text.toString());
                            result = "Divi is $sum";
                          });
                        },
                        child: Text("Division")),
                    SizedBox(height: 20,),
                    Text("$result")
                  ],
                ),
              ],
            ),
          ),
        )

        /*  Custombutton(
          btntext: "Button",
          bgColor: Colors.cyan,
          callback: () {
            print("Call back fun ..............");
          },
        )*/

        // gridviewLayout()
        // example()
        );
  }

  // Widget statefullWidget(TextEditingController t1, TextEditingController t2) {
  //   return
  // }

  Widget gridviewLayout() {
    return Container(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return Container(
            color: Colors.primaries[index % Colors.primaries.length],
            child: Text(
              "Name",
              style: TextStyle(
                  color: Colors.brown,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
          );
        },
      ),
      // GridView.extent(maxCrossAxisExtent: 500
      /*child: (GridView.count(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        children: [
          Container(
            color: Colors.brown,
          ),
          Container(
            color: Colors.amber,
          ),
          Container(
            color: Colors.cyanAccent,
          ),
          Container(
            color: Colors.black,
          ),
          Container(
            color: Colors.blueGrey,
          ),
        ],
      )),*/
    );
  }

  Widget example() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Login",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        Container(
          margin: EdgeInsets.only(right: 40, left: 40, top: 20),
          child: TextField(
            controller: name,
            decoration: InputDecoration(
                hintText: "Enter Name",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)))),
          ),
        ),
        Container(
          margin: EdgeInsets.only(right: 40, left: 40, top: 20),
          child: TextField(
            controller: pass,
            decoration: InputDecoration(
                hintText: "Enter Password ",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)))),
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 20),
          child: ElevatedButton(
            onPressed: () {
              String N = name.text.toString();
              String p = pass.text.toString();
              name.clear();
              pass.clear();
              print("Name - $N  Password - $p");
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: Text(
              "CLick",
              style: TextStyle(color: Colors.black),
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 20),
          child: ElevatedButton(
            onPressed: () async {
              // setState(() {});
              DateTime? datepicker = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030));

              if (datepicker != null) {
                print("date = $datepicker");
              }
            },
            child: Text(
              "Date Picker",
              style: TextStyle(color: Colors.black),
            ),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: 20),
          child: ElevatedButton(
            onPressed: () async {
              TimeOfDay? timepicker = await showTimePicker(
                  context: context, initialTime: TimeOfDay.now());

              if (timepicker != null) {
                print("Time  = $timepicker");
              }
            },
            child: Text(
              "Time Picker",
              style: TextStyle(color: Colors.black),
            ),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
          ),
        ),
        Text("Currunt Time ....${DateFormat("jms").format(time)}")
      ],
    );
  }
}
