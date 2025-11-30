import 'package:flutter/material.dart';
import 'package:only_add/home.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Addpage extends StatefulWidget {
  const Addpage({super.key});

  @override
  State<Addpage> createState() => _InputPageState();
}

class _InputPageState extends State<Addpage> {
  final TextEditingController nameController = TextEditingController();

  Future<void> saveAndGo() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("username", nameController.text.trim());

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) =>  Homepage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration:  InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Enter your name",
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveAndGo,
              child:  Text("Save & Go to Next Page"),
            )
          ],
        ),
      ),
    );
  }
}