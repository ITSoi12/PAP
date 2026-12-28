import 'dart:async';
import 'package:flutter/material.dart' hide Text;

import 'texto.dart';

class CronometroPopup extends StatefulWidget {
  final int estudoSegundos;
  final int pausaSegundos;
  final int repeticoes;
  final VoidCallback onFechar;
  final VoidCallback onTrocarTempo;

  const CronometroPopup({
    super.key,
    required this.estudoSegundos,
    required this.pausaSegundos,
    required this.repeticoes,
    required this.onFechar,
    required this.onTrocarTempo,
  });

  @override
  State<CronometroPopup> createState() => _CronometroPopupState();
}

class _CronometroPopupState extends State<CronometroPopup> {
  Timer? timer;

  late int tempoRestante;
  int repeticaoAtual = 1;

  bool minimizado = true;
  bool emEstudo = true;
  bool ativo = true;
  bool terminado = false;

  static const Color panelColor =
      Color.fromARGB(255, 200, 209, 217);

  static const Color buttonColor =
      Color.fromARGB(255, 166, 166, 166);

  @override
  void initState() {
    super.initState();
    tempoRestante = widget.estudoSegundos;
    iniciarTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void iniciarTimer() {
    timer?.cancel();

    timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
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
        minimizado = false;
        timer?.cancel();
      } else if (widget.pausaSegundos > 0) {
        emEstudo = false;
        tempoRestante = widget.pausaSegundos;
      } else {
        repeticaoAtual++;
        tempoRestante = widget.estudoSegundos;
      }
    } else {
      emEstudo = true;
      repeticaoAtual++;
      tempoRestante = widget.estudoSegundos;
    }
  }

  void pausarContinuar() {
    if (terminado) return;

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
    final resto = segundos % 60;

    return '${minutos.toString().padLeft(2, '0')}:'
        '${resto.toString().padLeft(2, '0')}';
  }

  Widget botaoPrincipal() {
    if (terminado) {
      return ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: widget.onTrocarTempo,
        icon: const Icon(Icons.timer_outlined),
        label: const Text('Trocar tempo'),
      );
    }

    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      onPressed: pausarContinuar,
      icon: Icon(
        ativo ? Icons.pause : Icons.play_arrow,
      ),
      label: Text(
        ativo ? 'Pausar' : 'Continuar',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: minimizado ? 190 : 300,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: panelColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.black54,
            width: 1.5,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.drag_indicator,
                  size: 20,
                  color: Colors.black54,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    terminado
                        ? 'Terminado'
                        : emEstudo
                            ? 'Estudo'
                            : 'Pausa',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                IconButton(
                  constraints: const BoxConstraints(
                    minWidth: 30,
                    minHeight: 30,
                  ),
                  padding: EdgeInsets.zero,
                  tooltip: traduzir(minimizado ? 'Expandir' : 'Minimizar'),
                  onPressed: () {
                    setState(() {
                      minimizado = !minimizado;
                    });
                  },
                  icon: Icon(
                    minimizado
                        ? Icons.open_in_full
                        : Icons.close_fullscreen,
                    size: 18,
                  ),
                ),
                IconButton(
                  constraints: const BoxConstraints(
                    minWidth: 30,
                    minHeight: 30,
                  ),
                  padding: EdgeInsets.zero,
                  tooltip: traduzir('Fechar'),
                  onPressed: widget.onFechar,
                  icon: const Icon(
                    Icons.close,
                    size: 18,
                  ),
                ),
              ],
            ),
            Text(
              formatarTempo(tempoRestante),
              style: TextStyle(
                fontSize: minimizado ? 30 : 48,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (!minimizado) ...[
              const SizedBox(height: 10),
              Text(
                terminado
                    ? 'Todas as repetições concluídas'
                    : 'Repetição $repeticaoAtual de ${widget.repeticoes}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 15),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  botaoPrincipal(),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColor,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: reiniciar,
                    icon: const Icon(Icons.restart_alt),
                    label: const Text('Reiniciar'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}