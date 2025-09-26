import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Button app"),
      ),
      body: Column(
        children: [
          TextButton(
            onPressed: () {
              print("click 1");
            },
            child: const Text(
              "Submit",
            ),
          ),
          ElevatedButton(
            onPressed: () {
              print("button 2");
            },
            child: const Text("Cancel"),
          ),
          IconButton(
              onPressed: () {
                print("icon click");
              },
              icon: const Icon(Icons.add)),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Enter your email",
                prefixIcon: Icon(Icons.email),
                suffixIcon: Icon(Icons.check),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Enter password",
                prefixIcon: Icon(Icons.password),
                suffixIcon: Icon(Icons.search_rounded),
              ),
              onChanged: (value) {
                print("search Text:$value");
              },
              onSubmitted: (value) {
                print("search Text : $value");
              },
            ),
          ),
        ],
      ),
    );
  }
}
