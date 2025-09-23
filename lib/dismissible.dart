import 'package:flutter/material.dart';
import 'package:faker/faker.dart';

class DismissibleWidget extends StatelessWidget {
  final Faker faker = Faker();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dismissible Widget')),
      body: ListView.builder(
        itemCount: 100,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(faker.person.name()),
            subtitle: Text(faker.lorem.sentence()),
            leading: CircleAvatar(
              backgroundImage: NetworkImage('https://via.placeholder.com/150'),
            ),
            trailing: Text(faker.commerce.price()),
          );
        },
      ),
    );
  }
}

extension on Faker {
  get commerce => null;
}
