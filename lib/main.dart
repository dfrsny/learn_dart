import 'package:flutter/material.dart';
import 'header.dart';
import 'package:flutter/rendering.dart' show debugPaintSizeEnabled;
// // import 'extract_widget.dart';
// import 'penggunaan_statefull.dart';
// import 'mapping_list.dart';
// import 'date_format.dart';
// import 'app_bar.dart';
import 'tab_bar.dart';
// import 'text_field.dart';
// import 'login_page.dart';

void main() {
  debugPaintSizeEnabled = false;
  // The MaterialApp provides the necessary context, including Directionality.
  runApp(const MaterialApp(home: TabBarWidget()));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text('My Flutter App')),
        body: ListView(
          children: [
            SizedBox(height: 20),
            // Menggunakan widget Header di bagian atas daftar
            Header(
              title: 'Selamat Datang!',
              subtitle: 'Ini adalah header kustom Anda.',
              trailing: 'Pengaturan',
            ),
            Divider(color: Colors.grey, thickness: 1),
            // Widget ListTile yang sudah ada
            ListTile(
              title: Text('Item 1'),
              subtitle: Text(
                'Subtitle 1',
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              leading: CircleAvatar(),
              trailing: Text('10.00'),
            ),
            Divider(color: Colors.grey, thickness: 1),
            ListTile(
              title: Text('Item 2'),
              subtitle: Text('Subtitle 2'),
              leading: CircleAvatar(),
              trailing: Text('15.50'),
            ),
            Divider(color: Colors.grey, thickness: 1),
            ListTile(
              title: Text('Item 3'),
              subtitle: Text('Subtitle 3'),
              leading: CircleAvatar(),
              trailing: Text('25.75'),
            ),
          ],
        ),
      ),
    );
  }
}
