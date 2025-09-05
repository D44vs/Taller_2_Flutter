import 'package:flutter/material.dart';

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
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
            Text("Encabezado fijo"),

            // Lista dentro del Column
            ListView(
              shrinkWrap: true, // <- evita error de tamaño infinito
              physics: NeverScrollableScrollPhysics(), // <- desactiva scroll propio
              children: [
                ListTile(title: Text("Item A", textAlign: TextAlign.center)),
                ListTile(title: Text("Item B", textAlign: TextAlign.center)),
                ListTile(title: Text("Item C", textAlign: TextAlign.center)),
            ],
          ),
          
        Text("Pie de página"),
        ],)  
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
