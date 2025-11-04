import 'package:flutter/material.dart';
import 'package:flutter_app_1/data/notofiers.dart';
import 'package:flutter_app_1/views/widget_tree.dart';

void main() {
  runApp(const MyApp());
}

// Stateful -> can refresh screen
// Stateless -> can't refresh
// setstate -> to refresh

List<Widget> modes=[
  MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.teal,
        brightness: Brightness.light,
      ),
    ),
    home: WidgetTree(),
  ),
  MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.teal,
        brightness: Brightness.dark,
      ),
    ),
    home: WidgetTree(),
  )

];


class MyApp extends StatefulWidget {
  const MyApp({super.key});


  @override
  State<StatefulWidget> createState() {
    return _MyHomePageState();
  }
}

class _MyHomePageState extends State<MyApp> {

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(valueListenable: isDarkModeNotifier,
        builder: (context, value, child) {
      return value ? modes.elementAt(0) : modes.elementAt(1);
        },
    );
  }
}
