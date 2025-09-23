import 'package:flutter/material.dart';

// The main entry point of the application.
// The top-level widget is a MaterialApp.

// Placeholder for the imported ImageWidget.
// All code is consolidated into this single file.
class ImageWidget extends StatelessWidget {
  const ImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Image Widget Content'));
  }
}

// Placeholder for the imported TextFieldWidget.
class TextFieldWidget extends StatelessWidget {
  const TextFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: TextField(
        decoration: InputDecoration(
          labelText: 'Placeholder Text Field',
          border: OutlineInputBorder(),
        ),
      ),
    );
  }
}

// Placeholder for the imported GridViewWidget.
class GridViewWidget extends StatelessWidget {
  const GridViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      padding: const EdgeInsets.all(16.0),
      children: List.generate(
        10,
        (index) => Container(
          color: Colors.blue[100 * (index % 9 + 1)],
          child: Center(
            child: Text(
              'Item $index',
              style: const TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}

// The main widget for the TabBar.
class TabBarWidget extends StatefulWidget {
  const TabBarWidget({super.key});

  @override
  State<TabBarWidget> createState() => _TabBarWidgetState();
}

class _TabBarWidgetState extends State<TabBarWidget> {
  String data = 'blum ada input';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Use a NetworkImage or a simple Icon instead of an AssetImage
              // to make the widget self-contained without an assets folder.
              const CircleAvatar(
                backgroundImage: NetworkImage(
                  'https://placehold.co/100x100/A0C9D9/fff?text=User',
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text('Tab Bar'),
                    IconButton(
                      icon: const Icon(Icons.more_vert),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
          bottom: const TabBar(
            indicatorColor: Colors.red,
            tabs: [
              Tab(icon: Icon(Icons.directions_car)),
              Tab(icon: Icon(Icons.directions_transit)),
              Tab(icon: Icon(Icons.directions_bike)),
            ],
          ),
        ),
        body: const TabBarView(
          children: [ImageWidget(), TextFieldWidget(), GridViewWidget()],
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: const <Widget>[
              DrawerHeader(
                decoration: BoxDecoration(color: Colors.blue),
                child: Text('Drawer Header'),
              ),
              ListTile(title: Text('Item 1')),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print('telah diklik');
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: const Text('Dialog Title'),
                  content: const Text('This is the content of the dialog.'),
                  actions: [
                    TextButton(
                      onPressed: () {
                        print('klik no');
                        setState(() {
                          data = 'False';
                        });
                        Navigator.of(context).pop();
                      },
                      child: const Text('Close'),
                    ),
                    TextButton(
                      onPressed: () {
                        print('klik yes');
                        setState(() {
                          data = 'True';
                        });
                        Navigator.of(context).pop();
                      },
                      child: const Text('Yes'),
                    ),
                  ],
                );
              },
            );
          },
        ),
        bottomNavigationBar: const BottomAppBar(
          child: Row(
            children: [
              IconButton(icon: Icon(Icons.menu), onPressed: null),
              Spacer(),
              IconButton(icon: Icon(Icons.search), onPressed: null),
              IconButton(icon: Icon(Icons.more_vert), onPressed: null),
            ],
          ),
        ),
      ),
    );
  }
}
