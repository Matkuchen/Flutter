import 'package:flutter/material.dart';

class Tarefa01 extends StatefulWidget {
  const Tarefa01({super.key});

  @override
  State<Tarefa01> createState() => _Tarefa01State();
}

class _Tarefa01State extends State<Tarefa01> {
  final List<bool> _selected = List<bool>.filled(6, false);

  void selecionarResposta(int index) {
    setState(() {
      for (int i = 0; i < _selected.length; i++) {
        _selected[i] = i == index;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            const Text(
              "Qual é a maior cordilheira do mundo?",
              style: TextStyle(fontSize: 25),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),

            CheckboxListTile(
              title: const Text('Montanhas Rochosas'),
              value: _selected[0],
              onChanged: (value) => selecionarResposta(0),
            ),
            CheckboxListTile(
              title: const Text('Cordilheira dos Andes'),
              value: _selected[1],
              onChanged: (value) => selecionarResposta(1),
            ),
            CheckboxListTile(
              title: const Text('Cordilheira do Himalaia'),
              value: _selected[2],
              onChanged: (value) => selecionarResposta(2),
            ),
            CheckboxListTile(
              title: const Text('Cordilheira do Cáucaso'),
              value: _selected[3],
              onChanged: (value) => selecionarResposta(3),
            ),
            CheckboxListTile(
              title: const Text('Alpes'),
              value: _selected[4],
              onChanged: (value) => selecionarResposta(4),
            ),
            CheckboxListTile(
              title: const Text('Cordilheira do Jura'),
              value: _selected[5],
              onChanged: (value) => selecionarResposta(5),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _onEnviarPressed,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14.0),
                  child: Text(
                    'enviar',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onEnviarPressed() {
    String mensagem;

    if (!_selected.contains(true)) {
      mensagem = "Selecione uma resposta";
    }
    else if (_selected[1]) {
      mensagem = "Resposta correta!";
    }
    else {
      mensagem = "Resposta errada!";
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensagem)),
    );
  }
}