import 'package:flutter/material.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({Key? key}) : super(key: key);

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int counter = 0;

  void _increment() {
    setState(() => counter++);
    print(counter);
  }

  void _decrement() {
    setState(() => counter--);
    print(counter);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter'),
        backgroundColor: Colors.cyan,
      ),
      body: Center(
        child: Text(
          'Counter value => $counter',
          style: const TextStyle(color: Colors.cyan, fontSize: 22),
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'increment',
            onPressed: _increment,
            backgroundColor: Colors.cyan,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 15),
          FloatingActionButton(
            heroTag: 'decrement',
            onPressed: _decrement,
            backgroundColor: Colors.cyan,
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
