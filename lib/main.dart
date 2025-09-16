import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  String displayTxt = "No Data Found";
  TextEditingController txtController = TextEditingController();
  List<String> tasks = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: Text(
          "To-Do List",
          style: GoogleFonts.oldStandardTt(
            color: const Color.fromARGB(255, 248, 248, 248),
            fontSize: 30,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 6, 223, 247),
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  child: TextField(
                    controller: txtController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      label: Text("Enter the Text"),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 10), 
                child: MaterialButton(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  minWidth: 90,
                  height: 54,
                  onPressed: () {
                    if (txtController.text.isNotEmpty) {
                      setState(() {
                        tasks.add(txtController.text);
                        txtController.clear();
                      });
                    }
                  },
                  child: const Text("Add"),
                ),
              ),
            ],
          ),
          Flexible(
            child: tasks.isEmpty
                ? Center(
                    child: Text(
                      displayTxt,
                      style: GoogleFonts.oldStandardTt(fontSize: 20),
                    ),
                  )
                : ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      return Row(
                        children: [
                          Expanded(
                            child: Container(
                             margin: EdgeInsets.only(right: 10, left: 10, bottom: 5),
                              color: const Color.fromARGB(255, 23, 78, 230),
                              padding: const EdgeInsets.all(15),
                              child: Text(
                                tasks[index],
                                style: GoogleFonts.oldStandardTt(fontSize: 20,color: Colors.white),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(right: 10),
                            child: MaterialButton(
                              minWidth: 90,
                              height: 54,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              color: Colors.white,
                              child: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  tasks.removeAt(index);
                                });
                              },
                            ),
                          )
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
