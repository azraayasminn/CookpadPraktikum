import 'package:flutter/material.dart';
import 'package:modul3/property_color.dart';
import 'package:modul3/property_heightdanwight.dart';
import 'package:modul3/property_margin.dart';
import 'package:modul3/property_padding.dart';
import 'package:modul3/property_transform.dart';
import 'package:modul3/property_decoration.dart';
import 'package:modul3/collumn_widget.dart';
import 'package:modul3/row_widget.dart';
import 'package:modul3/stack.dart';
import 'package:modul3/listview.dart';
import 'package:modul3/gridview.dart';
import 'package:modul3/cupertino.dart';
import 'package:modul3/alignment.dart';
import 'package:modul3/button.dart';
import 'package:modul3/date.dart';
import 'package:modul3/dialog.dart';
import 'package:modul3/materi_image.dart';
import 'package:modul3/materi_widget.dart';
import 'package:modul3/property_child.dart';
import 'package:modul3/scaffold.dart';
import 'package:modul3/seleksi_widget.dart';
import 'package:modul3/praktikum.dart';
import 'package:modul3/praktikum2.dart';
import 'package:modul3/praktikumlagi.dart';

void main() {
  runApp(CookpadApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}