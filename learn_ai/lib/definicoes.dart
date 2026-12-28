import 'package:flutter/material.dart' hide Text;

import 'texto.dart';

// Estado do modo escuro, usado por toda a aplicação.
final ValueNotifier<bool> modoEscuro = ValueNotifier<bool>(false);

// Mantém as cores originais.
const List<double> filtroClaro = <double>[
  1, 0, 0, 0, 0, //
  0, 1, 0, 0, 0, //
  0, 0, 1, 0, 0, //
  0, 0, 0, 1, 0, //
];

// Inverte a luminosidade, mantendo aproximadamente os tons.
const List<double> filtroEscuro = <double>[
  0.574, -1.430, -0.144, 0, 255, //
  -0.426, -0.430, -0.144, 0, 255, //
  -0.426, -1.430, 0.856, 0, 255, //
  0, 0, 0, 1, 0, //
];

class DefinicoesPage extends StatelessWidget {
  final String nomeUtilizador;
  final VoidCallback onEditarPerfil;
  final VoidCallback onSelecionarIA;

  const DefinicoesPage({
    super.key,
    required this.nomeUtilizador,
    required this.onEditarPerfil,
    required this.onSelecionarIA,
  });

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
        crossAxisAlignment: CrossAxisAlignment.stretch,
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

  Widget opcao(IconData icone, String texto, VoidCallback onPressed) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: fundo,
        foregroundColor: Colors.black,
        padding: const EdgeInsets.all(16),
        side: const BorderSide(color: Colors.black26),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      onPressed: onPressed,
      icon: Icon(icone),
      label: Text(texto),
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
                    traduzir('Definições'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: compacto ? 23 : 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    traduzir('Gere a tua conta e a aplicação.'),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 25),
                  caixa(
                    titulo: traduzir('Conta'),
                    conteudo: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text('${traduzir('Nome')}: $nomeUtilizador'),
                        const SizedBox(height: 12),
                        opcao(
                          Icons.person,
                          traduzir('Editar Perfil'),
                          onEditarPerfil,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixa(
                    titulo: traduzir('Inteligência Artificial'),
                    conteudo: opcao(
                      Icons.smart_toy_outlined,
                      traduzir('Selecionar IA'),
                      onSelecionarIA,
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixa(
                    titulo: traduzir('Aparência'),
                    conteudo: ValueListenableBuilder<bool>(
                      valueListenable: modoEscuro,
                      builder: (context, escuro, _) {
                        return Material(
                          color: fundo,
                          borderRadius: BorderRadius.circular(15),
                          child: SwitchListTile(
                            title: Text(traduzir('Modo escuro')),
                            secondary: const Icon(Icons.dark_mode),
                            value: escuro,
                            onChanged: (valor) {
                              modoEscuro.value = valor;
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixa(
                    titulo: traduzir('Idioma'),
                    conteudo: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: <String, String>{
                        'pt': 'Português',
                        'en': 'English',
                      }.entries.map((opcaoIdioma) {
                        return ChoiceChip(
                          label: Text(opcaoIdioma.value),
                          selected: idioma.value == opcaoIdioma.key,
                          backgroundColor: fundo,
                          onSelected: (_) {
                            idioma.value = opcaoIdioma.key;
                          },
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixa(
                    titulo: traduzir('Sobre'),
                    conteudo: Text(
                    traduzir('LearnAI: aplicação de apoio ao estudo com IA.'),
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