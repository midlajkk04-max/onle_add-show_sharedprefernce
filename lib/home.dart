import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _ShowPageState();
}

class _ShowPageState extends State<Homepage> {
  String? username;

  Future<void> loadName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      username = prefs.getString("username");
    });
  }

  @override
  void initState() {
    super.initState();
    loadName();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text("Page 2 ")),
      body: Center(
        child: Text(
          username ?? "No name saved",
          style:  TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}