import 'package:flutter/material.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Calculadora de Notas',
        theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
        home: const PaginaNotas(),
      );
}

class PaginaNotas extends StatefulWidget {
  const PaginaNotas({super.key});
  @override
  State<PaginaNotas> createState() => _PaginaNotasState();
}

class _PaginaNotasState extends State<PaginaNotas> {
  final _controllers = List.generate(4, (_) => TextEditingController());
  String _resultado = '';

  void _calcular() {
    final notas = <double>[];
    for (final c in _controllers) {
      final v = double.tryParse(c.text.replaceAll(',', '.'));
      if (v == null || v < 0 || v > 10) {
        setState(() => _resultado = 'Digite notas válidas entre 0 e 10.');
        return;
      }
      notas.add(v);
    }
    final media = notas.reduce((a, b) => a + b) / notas.length;
    final situacao = media >= 7
        ? 'Aprovado ✅'
        : media >= 5
            ? 'Recuperação ⚠️'
            : 'Reprovado ❌';
    setState(() =>
        _resultado = 'Média: ${media.toStringAsFixed(1)} — $situacao');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Calculadora de Notas')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            for (var i = 0; i < 4; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TextField(
                  controller: _controllers[i],
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                      labelText: 'Nota do ${i + 1}º bimestre',
                      border: const OutlineInputBorder()),
                ),
              ),
            FilledButton(onPressed: _calcular, child: const Text('Calcular')),
            const SizedBox(height: 16),
            Text(_resultado, style: Theme.of(context).textTheme.titleLarge),
          ]),
        ),
      );
}
