import 'package:flutter/material.dart';

class RiverpodScreen extends StatelessWidget {
  static final String name = "counter-riverpod";

  const RiverpodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter-Riverpod'),
      ),
      body: Placeholder(),
    );
  }
}