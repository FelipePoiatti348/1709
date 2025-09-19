import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(const Ex1SomaPage());
}

class Ex1SomaPage extends StatefulWidget {
  const Ex1SomaPage({super.key});

  @override
  State<Ex1SomaPage> createState() => _Ex1SomaPageState();
}

class _Ex1SomaPageState extends State<Ex1SomaPage> {
  final n1 = TextEditingController();
  final n2 = TextEditingController();
  double? resultado;

  void _somar() {
    final a = double.tryParse(n1.text);
    final b = double.tryParse(n2.text);
    if (a == null || b == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor digite um numero')),
      );
      return;
    }
    setState(() {
      resultado = a + b;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textoResultado = (resultado == null)
        ? 'Informe os dois numeros e aperte Somar'
        : 'Resultado: ${resultado!.toStringAsFixed(2)}';

    return Scaffold(
      appBar: AppBar(title: const Text('Ex01 - Soma de dois numeros')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            const Text(
              'digite dois numeros',

              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: Colors.amber,
                fontSize: 20,
                fontStyle: FontStyle.italic,
                backgroundColor: Colors.yellow,
              ),
            ),
            SizedBox(height: 10),

            TextField(
              controller: n1,
              decoration: InputDecoration(
                labelText: 'Primeiro numero',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: n2,
              decoration: InputDecoration(
                labelText: 'Segundo numero',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _somar,
              icon: const Icon(Icons.add),
              label: const Text('Somar'),
            ),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  textoResultado,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
