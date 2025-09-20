import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final String title;
  final String subtitle;
  final String trailing;

  Header({required this.title, required this.subtitle, required this.trailing});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      subtitle: Text(subtitle, overflow: TextOverflow.ellipsis, maxLines: 1),
      leading: CircleAvatar(),
      trailing: Text(trailing),
    );
  }
}
