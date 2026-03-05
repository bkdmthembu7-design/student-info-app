import 'package:flutter/material.dart';


void main() {

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    // MaterialApp = Google-style wrapper for our entire app

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // title = Name shown when switching between apps
      title: 'Student Info App',

      // theme = Visual styling for the whole app
      theme: ThemeData(
            appBarTheme: const AppBarTheme(
      backgroundColor: Colors.green,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 4,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.all(15),
        minimumSize: const Size(100,40),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),

        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 16),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ),

      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  // createState = Flutter calls this to create the state object

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  String studentName = "Mpho";

  // Current favorite subject (will change when button pressed)

  String favoriteSubject = "TPG316C";

  int subjectIndex = 0; // Tracks which subject we're on


  List<String> subjects = [
    "TPG316C",

    "SOD316C", 

    "CMN316C",

    "ITS316C",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Student Card"),

        backgroundColor: Colors.blue,

        centerTitle: true,

        actions: [
          IconButton(
            icon: const Icon(Icons.settings),

            onPressed: () {
              print("Settings pressed");
            },
          ),
        ],
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            
            padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              StudentInfoCard(studentName: studentName, favoriteSubject: favoriteSubject),
          
              const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState((){
                    subjectIndex = (subjectIndex + 1) % subjects.length;
          
                    favoriteSubject = subjects[subjectIndex];
                  });
                },
                child: const Text("Change Subject"),
              ),
          ),
            ],
          ),
        ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("FAB pressed");
        },

        child: const Icon(Icons.add),
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

class StudentInfoCard extends StatelessWidget {
  const StudentInfoCard({
    super.key,

    required this.studentName,

    required this.favoriteSubject,
  });

  final String studentName;

  final String favoriteSubject;

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding = Space INSIDE the container
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        // borderRadius = Rounded corners
        borderRadius: BorderRadius.circular(15),

        // border = Outline around the container
        border: Border.all(
          color: Colors.blue,

          width: 2, // 2 pixels thick
        ),
      ),

      // child = What's inside the container
      child: Column(
        children: [
          Text(
            "Student Name: $studentName",

            style: const TextStyle(fontSize: 24),
          ),

          // SizedBox = Empty space for spacing
          const SizedBox(height: 10),
          Text(
            "Favorite Subject: $favoriteSubject",

            style: const TextStyle(fontSize: 20, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
