import 'package:flutter/material.dart';

class MappingList extends StatelessWidget {
  final List<Map<String, dynamic>> myList = [
    {
      'Name': 'john',
      'Age': 20,
      'City': 'New York',
      'favColor': ['Red', 'Blue'],
    },
    {
      'Name': 'jane',
      'Age': 22,
      'City': 'Chicago',
      'favColor': ['green', 'Yellow'],
    },
    {
      'Name': 'doe',
      'Age': 25,
      'City': 'Los Angeles',
      'favColor': ['Black', 'white', 'Pink', 'Purple', 'Orange', 'Brown'],
    },
    {
      'Name': 'doe',
      'Age': 25,
      'City': 'Los Angeles',
      'favColor': ['Black', 'white'],
    },
    {
      'Name': 'doe',
      'Age': 25,
      'City': 'Los Angeles',
      'favColor': ['Black', 'white'],
    },
    {
      'Name': 'doe',
      'Age': 25,
      'City': 'Los Angeles',
      'favColor': ['Black', 'white'],
    },
    {
      'Name': 'doe',
      'Age': 25,
      'City': 'Los Angeles',
      'favColor': ['Black', 'white'],
    },
    {
      'Name': 'doe',
      'Age': 25,
      'City': 'Los Angeles',
      'favColor': ['Black', 'white'],
    },
    {
      'Name': 'doe',
      'Age': 25,
      'City': 'Los Angeles',
      'favColor': ['Black', 'white'],
    },
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('Mapping List Example')),
        body: ListView(
          children: myList.map((item) {
            return Card(
              margin: EdgeInsets.all(15.0),

              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(child: Text(item['Name'][0].toUpperCase())),
                      Padding(padding: const EdgeInsets.all(8.0)),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Name: ${item['Name']}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text('Age: ${item['Age']}'),
                          Text('City: ${item['City']}'),
                          SizedBox(
                            width: 300,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: (item['favColor'] as List<String>)
                                    .map(
                                      (color) => Padding(
                                        padding: const EdgeInsets.all(4.0),
                                        child: Container(
                                          child: Chip(label: Text(color)),
                                          // color: const Color.fromARGB(
                                          //   255,
                                          //   8,
                                          //   137,
                                          //   211,
                                          // ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
