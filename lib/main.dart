// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: AddToListScreen());
  }
}

class AddToListScreen extends StatefulWidget {
  const AddToListScreen({super.key});

  @override
  _AddToListScreenState createState() => _AddToListScreenState();
}

class _AddToListScreenState extends State<AddToListScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _items = [];

  void _addItem() {
    String text = _controller.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _items.add(text);
        _controller.clear(); // Clear input after adding
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Items to ListView")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Input area
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      labelText: "Enter item",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(onPressed: _addItem, child: Text("Add")),
              ],
            ),
            SizedBox(height: 20),

            // List area
            Expanded(
              child: _items.isEmpty
                  ? Center(child: Text("No items yet"))
                  : ListView.builder(
                      itemCount: _items.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: CircleAvatar(child: Text("${index + 1}")),
                          title: Text(_items[index]),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
