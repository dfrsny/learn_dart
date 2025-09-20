import 'package:flutter/material.dart';

class TextFieldWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Text Field Example')),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Enter your name',
                    border: OutlineInputBorder(),
                    icon: Icon(Icons.person),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  obscureText: true,
                  autofocus: true,
                  autocorrect: false,
                  showCursor: true,
                  decoration: InputDecoration(
                    labelText: 'Enter your password',
                    border: OutlineInputBorder(),
                    prefix: Icon(Icons.lock),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
