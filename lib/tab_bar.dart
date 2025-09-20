import 'package:flutter/material.dart';
import 'image_widget.dart';
import 'text_field.dart';
import 'grid_view.dart';
import 'dialog.dart';

class TabBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage('assets/images/sky.png'),
                ),
                Container(
                  margin: EdgeInsets.only(left: 8.0),
                  child: Row(
                    children: [
                      Text('Tab Bar'),
                      IconButton(icon: Icon(Icons.more_vert), onPressed: () {}),
                    ],
                  ),
                ),
              ],
            ),
            bottom: TabBar(
              indicatorColor: Colors.red,
              tabs: [
                Tab(icon: Icon(Icons.directions_car)),
                Tab(icon: Icon(Icons.directions_transit)),
                Tab(icon: Icon(Icons.directions_bike)),
              ],
            ),
          ),
          body: TabBarView(
            children: [ImageWidget(), TextFieldWidget(), GridViewWidget()],
          ),
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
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
              DialogWidget();
            },
            child: Icon(Icons.add),
          ),
          bottomNavigationBar: BottomAppBar(
            child: Row(
              children: [
                IconButton(icon: Icon(Icons.menu), onPressed: () {}),
                Spacer(),
                IconButton(icon: Icon(Icons.search), onPressed: () {}),
                IconButton(icon: Icon(Icons.more_vert), onPressed: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
