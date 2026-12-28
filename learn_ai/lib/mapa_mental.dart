import 'package:flutter/material.dart' hide Text;

import 'texto.dart';

class MapaMentalPage extends StatefulWidget {
  const MapaMentalPage({super.key});

  @override
  State<MapaMentalPage> createState() => _MapaMentalPageState();
}

class _MapaMentalPageState extends State<MapaMentalPage> {
  String materia = 'Geral';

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

  void gerarMapaMental() {
    if (materia == 'Centrada' && assuntoController.text.trim().isEmpty) {
      mostrarMensagem('Indica o assunto do mapa mental.');
      return;
    }

    mostrarMensagem('O mapa mental foi gerado');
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
                    'Mapa Mental',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: compacto ? 23 : 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Configura o mapa mental que queres criar.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 25),
                  caixaConfiguracao(
                    titulo: 'Matéria do mapa mental',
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
                              labelText: traduzir('Assunto do mapa mental'),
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
                      onPressed: gerarMapaMental,
                      icon: const Icon(Icons.map),
                      label: const FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Gerar Mapa Mental',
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