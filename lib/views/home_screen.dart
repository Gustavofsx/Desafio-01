import 'package:flutter/material.dart';
import 'provider_view.dart';
import 'riverpod_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simulador de Status Online'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: const [
            Text(
              'Usando Provider e Riverpod',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            // Widget que usa o Provider.
            Expanded(child: ProviderView()),
            SizedBox(height: 20),
            // Widget que usa o Riverpod.
            Expanded(child: RiverpodView()),
          ],
        ),
      ),
    );
  }
}
