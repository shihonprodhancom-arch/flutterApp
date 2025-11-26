import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Practice App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const Practical(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Custom AppBar class
class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  
  const MyAppBar({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      backgroundColor: Colors.deepPurple,
      foregroundColor: Colors.white,
      elevation: 4,
    );
  }
}

class Practical extends StatelessWidget {
  const Practical({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: "APP bar"),
      drawer: MyDrawer(),
      body: Center(
        child: Container(
          height: double.infinity,
          width: 200.0,
          color: const Color.fromARGB(255, 165, 103, 46),
          child: Center(
            child: Text(
              'Hello',
              style: TextStyle(
                fontSize: 24,
                color: Colors.deepOrange,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Simple Drawer widget
class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.deepPurple),
            child: Text(
              "My Drawer",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            title: const Text("Home"),
            leading: const Icon(Icons.home),
            onTap: () {},
          ),
          ListTile(
            title: const Text("Settings"),
            leading: const Icon(Icons.settings),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}