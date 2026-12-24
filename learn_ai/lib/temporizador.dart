import 'package:flutter/material.dart';
import 'main.dart';

class TemporizadorPage extends StatelessWidget {
  final int estudoInicial;
  final int pausaInicial;
  final int repeticoesIniciais;

  const TemporizadorPage({
    super.key,
    this.estudoInicial = 1500,
    this.pausaInicial = 300,
    this.repeticoesIniciais = 3,
  });

  @override
  Widget build(BuildContext context) {
    return LearnAIPage(
      paginaTemporizador: true,
      estudoInicial: estudoInicial,
      pausaInicial: pausaInicial,
      repeticoesIniciais: repeticoesIniciais,
    );
  }
}