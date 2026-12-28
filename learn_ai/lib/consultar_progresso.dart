import 'package:flutter/material.dart' hide Text;

import 'texto.dart';

class ConsultarProgressoPage extends StatelessWidget {
  const ConsultarProgressoPage({super.key});

  // Notas de exemplo (0 a 100), uma por cada Quiz.
  static const List<int> notasQuizzes = <int>[65, 80, 45, 90];

  static const Color fundo = Color.fromARGB(255, 235, 235, 235);
  static const Color painel = Color.fromARGB(255, 200, 209, 217);

  Widget caixa({
    required String titulo,
    required Widget conteudo,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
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
          Text(
            titulo,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          conteudo,
        ],
      ),
    );
  }

  Widget linha(IconData icone, String titulo, String valor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: fundo,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black26),
      ),
      child: Row(
        children: [
          Icon(icone, color: Colors.black),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              titulo,
              style: const TextStyle(fontSize: 16),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            valor,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget graficoNotas() {
    if (notasQuizzes.isEmpty) {
      return const Text('Ainda não realizaste nenhum Quiz.');
    }

    const double alturaGrafico = 180;

    int soma = 0;
    int contadorQuizzes = 0;

    for (final int nota in notasQuizzes) {
      soma += nota;
      contadorQuizzes++;
    }

    final double media = soma / contadorQuizzes;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Valores de exemplo'),
        const SizedBox(height: 15),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Escala de 0 a 100%.
            const SizedBox(
              height: alturaGrafico,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('100%', style: TextStyle(fontSize: 12)),
                  Text('50%', style: TextStyle(fontSize: 12)),
                  Text('0%', style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(notasQuizzes.length, (indice) {
                    final int nota = notasQuizzes[indice].clamp(0, 100);

                    return SizedBox(
                      width: 70,
                      child: Column(
                        children: [
                          Container(
                            height: alturaGrafico,
                            alignment: Alignment.bottomCenter,
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: Colors.black,
                                  width: 1.5,
                                ),
                              ),
                            ),
                            child: Container(
                              width: 36,
                              height: alturaGrafico * nota / 100,
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(8),
                                ),
                                border: Border.all(color: Colors.black),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '$nota%',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Quiz ${indice + 1}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        linha(
          Icons.calculate,
          'Média dos Quizzes',
          '${media.round()}%',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool compacto = constraints.maxWidth < 500;

        return Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(compacto ? 10 : 25),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 650),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Consultar Progresso',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: compacto ? 23 : 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Acompanha a tua evolução no estudo.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 25),
                  caixa(
                    titulo: 'Resumo',
                    conteudo: Column(
                      children: [
                        linha(Icons.timer, 'Tempo de estudo', '00:00'),
                        linha(
                          Icons.quiz,
                          'Quizzes realizados',
                          '${notasQuizzes.length}',
                        ),
                        linha(Icons.style, 'Flashcards estudados', '0'),
                        linha(Icons.description, 'Exercícios feitos', '0'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixa(
                    titulo: 'Aproveitamento nos Quizzes',
                    conteudo: graficoNotas(),
                  ),
                  const SizedBox(height: 20),
                  caixa(
                    titulo: 'Atividade recente',
                    conteudo: const Text('Ainda não existem atividades.'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}