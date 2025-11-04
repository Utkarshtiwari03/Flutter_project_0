// import 'package:flutter/cupertino.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app_1/data/notofiers.dart';
import 'package:flutter_app_1/views/pages/cart_page.dart';
import 'package:flutter_app_1/views/pages/home_page.dart';
import 'package:flutter_app_1/views/widgets/navbar_widget.dart';


List<Widget> pages=[
  HomePage(),
  CartPage()
];


class WidgetTree extends StatelessWidget{
  const WidgetTree({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Flutter Docs'),
          centerTitle: true,
          // leading: Icon(Icons.menu),
          actions: [
            IconButton(
                onPressed: () {
                  isDarkModeNotifier.value =!isDarkModeNotifier.value;
                },

                icon:  ValueListenableBuilder(
                  valueListenable: isDarkModeNotifier,
                  builder: (context, isDarkMode, child) {
                    return Icon(
                        isDarkMode ? Icons.dark_mode : Icons.light_mode
                    );
                  },
                ))
          ],
        ),

        //value listener for change body
        body: ValueListenableBuilder(
            valueListenable: selectedPageNotifier,
            builder: (context, value, child) {
              return pages.elementAt(value);
            },),

        // floatingActionButton: (FloatingActionButton(
        //   onPressed: () {},
        //   child: Icon(Icons.add),
        // )),

        drawer: SafeArea(
          child: Drawer(
            child: Column(
              children: [
                DrawerHeader(child: Text("Log Out")),
                ListTile(title: Text("Profile")),
              ],
            ),
          ),
        ),

        bottomNavigationBar:NavbarWidget()
    );
  }
}