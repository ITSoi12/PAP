import 'dart:async';
import 'package:flutter/material.dart' hide Text;

import 'texto.dart';

class Cronometro extends StatefulWidget {
  final int estudoSegundos;
  final int pausaSegundos;
  final int repeticoes;

  const Cronometro({
    super.key,
    required this.estudoSegundos,
    required this.pausaSegundos,
    required this.repeticoes,
  });

  @override
  State<Cronometro> createState() => _CronometroState();
}

class _CronometroState extends State<Cronometro> {
  Timer? timer;

  late int tempoRestante;
  late int repeticaoAtual;

  bool emEstudo = true;
  bool ativo = true;
  bool terminado = false;

  @override
  void initState() {
    super.initState();

    tempoRestante = widget.estudoSegundos;
    repeticaoAtual = 1;

    iniciarTimer();
  }

  void iniciarTimer() {
    timer?.cancel();

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted || !ativo || terminado) return;

        setState(() {
          if (tempoRestante > 0) {
            tempoRestante--;
          }

          if (tempoRestante == 0) {
            proximaFase();
          }
        });
      },
    );
  }

  void proximaFase() {
    if (emEstudo) {
      if (repeticaoAtual >= widget.repeticoes) {
        terminado = true;
        ativo = false;
        timer?.cancel();
      } else {
        emEstudo = false;
        tempoRestante = widget.pausaSegundos;
      }
    } else {
      emEstudo = true;
      repeticaoAtual++;
      tempoRestante = widget.estudoSegundos;
    }
  }

  void pausarContinuar() {
    setState(() {
      ativo = !ativo;
    });
  }

  void reiniciar() {
    setState(() {
      tempoRestante = widget.estudoSegundos;
      repeticaoAtual = 1;
      emEstudo = true;
      ativo = true;
      terminado = false;
    });

    iniciarTimer();
  }

  String formatarTempo(int segundos) {
    final minutos = segundos ~/ 60;
    final restoSegundos = segundos % 60;

    return '${minutos.toString().padLeft(2, '0')}:'
        '${restoSegundos.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 320,
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 200, 209, 217),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              terminado
                  ? 'Sessão terminada'
                  : emEstudo
                      ? 'Tempo de estudo'
                      : 'Tempo de pausa',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              formatarTempo(tempoRestante),
              style: const TextStyle(
                fontSize: 55,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              'Repetição $repeticaoAtual de ${widget.repeticoes}',
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color.fromARGB(255, 166, 166, 166),
                    foregroundColor: Colors.black,
                  ),
                  onPressed: terminado ? null : pausarContinuar,
                  icon: Icon(
                    ativo ? Icons.pause : Icons.play_arrow,
                  ),
                  label: Text(
                    ativo ? 'Pausar' : 'Continuar',
                  ),
                ),

                const SizedBox(width: 10),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color.fromARGB(255, 166, 166, 166),
                    foregroundColor: Colors.black,
                  ),
                  onPressed: reiniciar,
                  icon: const Icon(Icons.restart_alt),
                  label: const Text('Reiniciar'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}