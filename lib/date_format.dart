import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Import this line

class DateFormatWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hello User', style: TextStyle(fontSize: 18)),
                  Text(
                    DateFormat.yMMMMEEEEd().format(DateTime.now()),
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
              Icon(Icons.menu, size: 20),
            ],
          ),
          backgroundColor:
              Colors.blueAccent, // Mengubah warna latar belakang AppBar
          elevation: 20, // Menambahkan bayangan
          actionsPadding: EdgeInsets.all(10),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(child: Text('Date Format Example')),
            Center(child: Text(DateFormat.yMMMEd().format(DateTime.now()))),
          ],
        ),
      ),
    );
  }
}
