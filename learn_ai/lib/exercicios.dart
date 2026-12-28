import 'package:flutter/material.dart' hide Text;

import 'texto.dart';
import 'package:flutter/services.dart';

class ExerciciosPage extends StatefulWidget {
  final int documentosSelecionados;

  const ExerciciosPage({
    super.key,
    this.documentosSelecionados = 0,
  });

  @override
  State<ExerciciosPage> createState() => _ExerciciosPageState();
}

class _ExerciciosPageState extends State<ExerciciosPage> {
  int numeroExercicios = 10;
  bool exerciciosPersonalizados = false;

  String dificuldade = 'Média';
  String tipoExercicios = 'Misto';
  String materia = 'Geral';

  final TextEditingController numeroController =
      TextEditingController(text: '10');

  final TextEditingController assuntoController =
      TextEditingController();

  static const Color backgroundColor =
      Color.fromARGB(255, 235, 235, 235);

  static const Color panelColor =
      Color.fromARGB(255, 200, 209, 217);

  static const Color circleColor =
      Color.fromARGB(255, 180, 180, 180);

  @override
  void dispose() {
    numeroController.dispose();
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

  void mostrarAvisoLimite() {
    if (!mounted) return;

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: panelColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(
              color: Colors.black,
              width: 1.5,
            ),
          ),
          title: const Row(
            children: [
              Icon(Icons.warning_amber_rounded),
              SizedBox(width: 10),
              Expanded(child: Text('Aviso')),
            ],
          ),
          content: const Text(
            'O número máximo permitido é de 100 exercícios.',
          ),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: panelColor,
                foregroundColor: Colors.black,
                side: const BorderSide(
                  color: Colors.black,
                  width: 1.5,
                ),
              ),
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void validarNumeroPersonalizado(String valor) {
    final numero = int.tryParse(valor);

    if (numero == null) return;

    if (numero > 100) {
      mostrarAvisoLimite();
      return;
    }

    if (numero >= 1) {
      numeroExercicios = numero;
    }
  }

  void gerarExercicios() {
    if (exerciciosPersonalizados) {
      final numero = int.tryParse(numeroController.text.trim());

      if (numero != null && numero > 100) {
        numeroController.clear();
        mostrarAvisoLimite();
        return;
      }

      if (numero == null || numero < 1) {
        mostrarMensagem('Introduz um número válido entre 1 e 100.');
        return;
      }

      setState(() {
        numeroExercicios = numero;
      });
    }

    if (materia == 'Centrada' && assuntoController.text.trim().isEmpty) {
      mostrarMensagem('Indica o assunto dos exercícios.');
      return;
    }

    mostrarMensagem('Os exercícios foram gerados');
  }

  Widget caixaConfiguracao({
    required String titulo,
    required Widget conteudo,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: panelColor,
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

  Widget opcaoSelecionavel({
    required String titulo,
    required String descricao,
    required bool selecionado,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: selecionado ? circleColor : backgroundColor,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: onPressed,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: selecionado ? Colors.black : Colors.black26,
                width: selecionado ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  selecionado
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: Colors.black,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titulo,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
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

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compacto = constraints.maxWidth < 500;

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
                    'Exercícios',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: compacto ? 23 : 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Configura os exercícios que queres realizar.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 25),
                  caixaConfiguracao(
                    titulo: 'Documentos selecionados',
                    conteudo: Text(
                      widget.documentosSelecionados == 0
                          ? 'Nenhum documento selecionado.'
                          : '${widget.documentosSelecionados} documentos selecionados',
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixaConfiguracao(
                    titulo: 'Número de exercícios',
                    conteudo: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            ...[5, 10, 15, 20, 30].map((numero) {
                              final selecionado =
                                  !exerciciosPersonalizados &&
                                  numeroExercicios == numero;

                              return ChoiceChip(
                                label: Text('$numero'),
                                selected: selecionado,
                                selectedColor: circleColor,
                                backgroundColor: backgroundColor,
                                side: BorderSide(
                                  color: selecionado
                                      ? Colors.black
                                      : Colors.black26,
                                  width: selecionado ? 2 : 1,
                                ),
                                onSelected: (_) {
                                  setState(() {
                                    numeroExercicios = numero;
                                    exerciciosPersonalizados = false;
                                  });
                                },
                              );
                            }),
                            ChoiceChip(
                              label: const Text('Personalizado'),
                              selected: exerciciosPersonalizados,
                              selectedColor: circleColor,
                              backgroundColor: backgroundColor,
                              side: BorderSide(
                                color: exerciciosPersonalizados
                                    ? Colors.black
                                    : Colors.black26,
                                width: exerciciosPersonalizados ? 2 : 1,
                              ),
                              onSelected: (_) {
                                setState(() {
                                  exerciciosPersonalizados = true;
                                  numeroController.text = '$numeroExercicios';
                                });
                              },
                            ),
                          ],
                        ),
                        if (exerciciosPersonalizados) ...[
                          const SizedBox(height: 15),
                          TextField(
                            controller: numeroController,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(6),
                            ],
                            decoration: InputDecoration(
                              labelText: traduzir('Número de exercícios'),
                              hintText: traduzir('Entre 1 e 100'),
                              filled: true,
                              fillColor: backgroundColor,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            onChanged: validarNumeroPersonalizado,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixaConfiguracao(
                    titulo: 'Dificuldade',
                    conteudo: Column(
                      children: ['Fácil', 'Média', 'Difícil'].map((nivel) {
                        return opcaoSelecionavel(
                          titulo: nivel,
                          descricao: 'Exercícios de dificuldade $nivel.',
                          selecionado: dificuldade == nivel,
                          onPressed: () {
                            setState(() {
                              dificuldade = nivel;
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixaConfiguracao(
                    titulo: 'Tipo de exercícios',
                    conteudo: Column(
                      children: [
                        'Escolha múltipla',
                        'Verdadeiro/Falso',
                        'Resposta aberta',
                        'Misto',
                      ].map((tipo) {
                        String descricao;

                        switch (tipo) {
                          case 'Escolha múltipla':
                            descricao =
                                'Escolhe a resposta correta entre várias opções.';
                            break;
                          case 'Verdadeiro/Falso':
                            descricao =
                                'Indica se uma afirmação é verdadeira ou falsa.';
                            break;
                          case 'Resposta aberta':
                            descricao =
                                'Escreve a tua própria resposta ao exercício.';
                            break;
                          default:
                            descricao =
                                'Combinação dos três tipos de exercícios.';
                        }

                        return opcaoSelecionavel(
                          titulo: tipo,
                          descricao: descricao,
                          selecionado: tipoExercicios == tipo,
                          onPressed: () {
                            setState(() {
                              tipoExercicios = tipo;
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixaConfiguracao(
                    titulo: 'Matéria dos exercícios',
                    conteudo: Column(
                      children: [
                        opcaoSelecionavel(
                          titulo: 'Geral',
                          descricao: 'Toda a matéria selecionada.',
                          selecionado: materia == 'Geral',
                          onPressed: () {
                            setState(() {
                              materia = 'Geral';
                            });
                          },
                        ),
                        opcaoSelecionavel(
                          titulo: 'Centrada',
                          descricao: 'Um assunto específico.',
                          selecionado: materia == 'Centrada',
                          onPressed: () {
                            setState(() {
                              materia = 'Centrada';
                            });
                          },
                        ),
                        if (materia == 'Centrada')
                          TextField(
                            controller: assuntoController,
                            decoration: InputDecoration(
                              labelText: traduzir('Assunto dos exercícios'),
                              border: OutlineInputBorder(),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),
                  SizedBox(
                    height: 60,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: panelColor,
                        foregroundColor: Colors.black,
                        side: const BorderSide(
                          color: Colors.black,
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: gerarExercicios,
                      icon: const Icon(Icons.description),
                      label: const FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Gerar Exercícios',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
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