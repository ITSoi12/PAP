import 'package:flutter/material.dart' hide Text;

import 'texto.dart';

class FlashcardsPage extends StatefulWidget {
  const FlashcardsPage({super.key});

  @override
  State<FlashcardsPage> createState() => _FlashcardsPageState();
}

class _FlashcardsPageState extends State<FlashcardsPage> {
  String tipoEstudo = 'Geral';

  bool flashcardsGerados = false;
  bool mostrarResposta = false;

  int indiceAtual = 0;

  final TextEditingController assuntoController =
      TextEditingController();

  final List<Map<String, String>> flashcards =
      <Map<String, String>>[];

  static const Color fundo =
      Color.fromARGB(255, 235, 235, 235);

  static const Color painel =
      Color.fromARGB(255, 200, 209, 217);

  static const Color selecionado =
      Color.fromARGB(255, 180, 180, 180);

  @override
  void dispose() {
    assuntoController.dispose();
    super.dispose();
  }

  void mostrarMensagem(String mensagem) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void gerarFlashcards() {
    if (tipoEstudo == 'Centrado' &&
        assuntoController.text.trim().isEmpty) {
      mostrarMensagem(
        'Indica o assunto que queres estudar.',
      );
      return;
    }

    mostrarMensagem(
      'Os flashcards foram gerados',
    );
  }

  void proximoFlashcard() {
    if (flashcards.isEmpty) return;

    if (indiceAtual >= flashcards.length - 1) return;

    setState(() {
      indiceAtual++;
      mostrarResposta = false;
    });
  }

  void flashcardAnterior() {
    if (flashcards.isEmpty) return;

    if (indiceAtual <= 0) return;

    setState(() {
      indiceAtual--;
      mostrarResposta = false;
    });
  }

  void virarFlashcard() {
    if (flashcards.isEmpty) return;

    setState(() {
      mostrarResposta = !mostrarResposta;
    });
  }

  void voltarConfiguracao() {
    setState(() {
      flashcardsGerados = false;
      mostrarResposta = false;
      indiceAtual = 0;
    });
  }

  Widget opcao({
    required String titulo,
    required String descricao,
    required bool escolhida,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: escolhida ? selecionado : fundo,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: onPressed,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: escolhida
                    ? Colors.black
                    : Colors.black26,
                width: escolhida ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  escolhida
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: Colors.black,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        titulo,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        descricao,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget configuracao(bool compacto) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Flashcards',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: compacto ? 23 : 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Escolhe a matéria que queres estudar.',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 25),
        Container(
          padding: EdgeInsets.all(
            compacto ? 12 : 18,
          ),
          decoration: BoxDecoration(
            color: painel,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.black,
              width: 1.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Tipo de estudo',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              opcao(
                titulo: 'Estudo Geral',
                descricao:
                    'Cria um flashcard para cada minitópico importante da matéria.',
                escolhida: tipoEstudo == 'Geral',
                onPressed: () {
                  setState(() {
                    tipoEstudo = 'Geral';
                  });
                },
              ),
              opcao(
                titulo: 'Estudo Centrado',
                descricao:
                    'Cria os flashcards necessários sobre um assunto específico.',
                escolhida: tipoEstudo == 'Centrado',
                onPressed: () {
                  setState(() {
                    tipoEstudo = 'Centrado';
                  });
                },
              ),
              if (tipoEstudo == 'Centrado') ...[
                const SizedBox(height: 10),
                TextField(
                  controller: assuntoController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: traduzir('Assunto dos flashcards'),
                    hintText:
                        traduzir('Exemplo: Equações do segundo grau'),
                    filled: true,
                    fillColor: fundo,
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(15),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 25),
        SizedBox(
          height: 60,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: painel,
              foregroundColor: Colors.black,
              side: const BorderSide(
                color: Colors.black,
                width: 1.5,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: gerarFlashcards,
            icon: const RotatedBox(
              quarterTurns: 2,
              child: Icon(
                Icons.style,
                size: 24,
              ),
            ),
            label: const Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'Gerar Flashcards',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget visualizarFlashcards(bool compacto) {
    if (flashcards.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Ainda não existem flashcards.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: voltarConfiguracao,
              child: const Text('Voltar à configuração'),
            ),
          ],
        ),
      );
    }

    final int indiceSeguro =
        indiceAtual.clamp(0, flashcards.length - 1);

    final Map<String, String> flashcard =
        flashcards[indiceSeguro];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Flashcards',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: compacto ? 23 : 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Cartão ${indiceSeguro + 1} de ${flashcards.length}',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: compacto ? 15 : 18,
          ),
        ),
        const SizedBox(height: 20),
        Material(
          color: painel,
          borderRadius: BorderRadius.circular(25),
          child: InkWell(
            borderRadius: BorderRadius.circular(25),
            onTap: virarFlashcard,
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(
                minHeight: 230,
              ),
              padding: EdgeInsets.all(
                compacto ? 15 : 25,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: Colors.black,
                  width: 1.5,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    mostrarResposta
                        ? 'Resposta'
                        : 'Pergunta',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    mostrarResposta
                        ? flashcard['resposta'] ?? ''
                        : flashcard['pergunta'] ?? '',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: compacto ? 16 : 20,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Clica no cartão para virar.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 25),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 15,
          runSpacing: 10,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: painel,
                foregroundColor: Colors.black,
                side: const BorderSide(
                  color: Colors.black,
                  width: 1.5,
                ),
              ),
              onPressed: indiceSeguro > 0
                  ? flashcardAnterior
                  : null,
              icon: const Icon(Icons.arrow_back),
              label: const Text('Anterior'),
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: painel,
                foregroundColor: Colors.black,
                side: const BorderSide(
                  color: Colors.black,
                  width: 1.5,
                ),
              ),
              onPressed:
                  indiceSeguro < flashcards.length - 1
                      ? proximoFlashcard
                      : null,
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Próximo'),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Center(
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black,
              backgroundColor: painel,
              side: const BorderSide(
                color: Colors.black,
                width: 1.5,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            onPressed: voltarConfiguracao,
            child: const Text(
              'Voltar à configuração',
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool compacto =
            constraints.maxWidth < 500;

        return Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(
              compacto ? 10 : 25,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 650,
              ),
              child: flashcardsGerados
                  ? visualizarFlashcards(compacto)
                  : configuracao(compacto),
            ),
          ),
        );
      },
    );
  }
}