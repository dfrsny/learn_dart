import 'package:flutter/material.dart';

class AppBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          leading: Container(
            margin: EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage('assets/images/sky.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          title: Text('My Flutter App'),
          centerTitle: true,
          actions: [Container(), Icon(Icons.menu)],
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(100),
            child: Container(width: 350, height: 100, color: Colors.black),
          ),
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple, Colors.pink],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
