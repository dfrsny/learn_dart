import 'package:flutter/material.dart';

class GridViewWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Grid View Example')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(10),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          children: [
            Card(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: EdgeInsets.only(bottom: 10),
                    width: 50,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage('assets/images/sky.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text('Favorite', style: TextStyle(fontSize: 16)),
                  ButtonTheme(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text('Chapter 1'),
                    ),
                  ),
                ],
              ),
            ),
            Container(color: Colors.red, height: 100, width: 100),
            Container(color: Colors.blue, height: 100, width: 100),
            Container(color: Colors.green, height: 100, width: 100),
            Container(color: Colors.yellow, height: 100, width: 100),
            Container(color: Colors.orange, height: 100, width: 100),
            Container(color: Colors.purple, height: 100, width: 100),
            Container(color: Colors.purple, height: 100, width: 100),
            Container(color: Colors.purple, height: 100, width: 100),
            Container(color: Colors.purple, height: 100, width: 100),
            Container(color: Colors.purple, height: 100, width: 100),
            Container(color: Colors.purple, height: 100, width: 100),
          ],
        ),
      ),
    );
  }
}
