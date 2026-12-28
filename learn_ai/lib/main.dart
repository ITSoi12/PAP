import 'dart:math' as math;
import 'package:flutter/material.dart' hide Text;

import 'texto.dart';
import 'package:flutter/services.dart';
import 'login.dart';
import 'criar_conta.dart';
import 'falar_com_ia.dart';
import 'editar_perfil.dart';
import 'selecionar_ia.dart';
import 'biblioteca.dart';
import 'temporizador.dart';
import 'cronometro_popup.dart';
import 'estudar.dart';
import 'quiz.dart';
import 'flashcards.dart';
import 'exercicios.dart';
import 'consultar_progresso.dart';
import 'mapa_mental.dart';
import 'definicoes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return ValueListenableBuilder<bool>(
          valueListenable: modoEscuro,
          builder: (context, escuro, _) {
            // O filtro fica sempre presente para não reiniciar as páginas.
            return ColorFiltered(
              colorFilter: ColorFilter.matrix(
                escuro ? filtroEscuro : filtroClaro,
              ),
              child: child,
            );
          },
        );
      },
      home: const LearnAIPage(),
    );
  }
}

class LearnAIPage extends StatefulWidget {
  final bool paginaIA;
  final bool paginaBiblioteca;
  final bool paginaTemporizador;
  final bool paginaEstudar;
  final bool paginaQuiz;
  final bool paginaFlashcards;
  final bool paginaExercicios;
  final bool paginaProgresso;
  final bool paginaMapaMental;
  final bool paginaDefinicoes;

  final int estudoInicial;
  final int pausaInicial;
  final int repeticoesIniciais;

  const LearnAIPage({
    super.key,
    this.paginaIA = false,
    this.paginaBiblioteca = false,
    this.paginaTemporizador = false,
    this.paginaEstudar = false,
    this.paginaQuiz = false,
    this.paginaFlashcards = false,
    this.paginaExercicios = false,
    this.paginaProgresso = false,
    this.paginaMapaMental = false,
    this.paginaDefinicoes = false,
    this.estudoInicial = 1500,
    this.pausaInicial = 300,
    this.repeticoesIniciais = 3,
  });

  @override
  State<LearnAIPage> createState() => _LearnAIPageState();
}

class _LearnAIPageState extends State<LearnAIPage> {
  bool leftMinimized = false;
  bool rightMinimized = false;

  String nomeUtilizador = 'Utilizador';
  String modoEstudo = 'Explicação';
  String tipoEstudo = 'Estudo Geral';

  int numeroPerguntas = 10;
  bool perguntasPersonalizadas = false;

  String dificuldadeQuiz = 'Média';
  String tipoPerguntas = 'Misto';
  String materiaQuiz = 'Geral';

  late final TextEditingController messageController;
  late final TextEditingController temaController;
  late final TextEditingController assuntoQuizController;

  final TextEditingController tempoQuizController =
      TextEditingController();

  String digitosTempo = '';

  final TextEditingController perguntasController =
      TextEditingController(text: '10');

  late int estudoMinutos;
  late int estudoSegundos;
  late int pausaMinutos;
  late int pausaSegundos;
  late int repeticoes;

  final List<String> ficheiros = [];
  final Set<String> ficheirosSelecionados = {};

  Map<String, int>? configuracaoTemporizador;

  Offset posicaoCronometro = const Offset(20, 20);
  int versaoCronometro = 0;

  final GlobalKey chaveCronometro = GlobalKey();

  double larguraCronometro = 190;
  double alturaCronometro = 130;

  static const Color backgroundColor =
      Color.fromARGB(255, 235, 235, 235);

  static const Color panelColor =
      Color.fromARGB(255, 200, 209, 217);

  static const Color circleColor =
      Color.fromARGB(255, 180, 180, 180);

  static const Color buttonColor =
      Color.fromARGB(255, 166, 166, 166);

  void atualizarIdioma() {
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    idioma.addListener(atualizarIdioma);

    messageController = TextEditingController();
    temaController = TextEditingController();
    assuntoQuizController = TextEditingController();

    estudoMinutos = widget.estudoInicial ~/ 60;
    estudoSegundos = widget.estudoInicial % 60;
    pausaMinutos = widget.pausaInicial ~/ 60;
    pausaSegundos = widget.pausaInicial % 60;
    repeticoes = widget.repeticoesIniciais;
  }

  @override
  void dispose() {
    idioma.removeListener(atualizarIdioma);
    messageController.dispose();
    temaController.dispose();
    assuntoQuizController.dispose();
    tempoQuizController.dispose();
    perguntasController.dispose();
    super.dispose();
  }

  void mostrarMensagem(String mensagem) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void mostrarAvisoPerguntas() {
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
            'O número máximo permitido é de 100 perguntas.',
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

  void validarPerguntasPersonalizadas(String valor) {
    final numero = int.tryParse(valor);

    if (numero == null) return;

    if (numero > 100) {
      mostrarAvisoPerguntas();
      return;
    }

    if (numero >= 1) {
      numeroPerguntas = numero;
    }
  }

  TextEditingValue formatarTempo(
    TextEditingValue antigo,
    TextEditingValue novo,
  ) {
    final textoAntigo = antigo.text;
    final textoNovo = novo.text;

    // Só mudou a posição do cursor.
    if (textoNovo == textoAntigo) return novo;

    // Descobre o que foi escrito.
    var inicio = 0;
    while (inicio < textoAntigo.length &&
        inicio < textoNovo.length &&
        textoAntigo[inicio] == textoNovo[inicio]) {
      inicio++;
    }

    var fim = 0;
    while (fim < textoAntigo.length - inicio &&
        fim < textoNovo.length - inicio &&
        textoAntigo[textoAntigo.length - 1 - fim] ==
            textoNovo[textoNovo.length - 1 - fim]) {
      fim++;
    }

    final escrito = textoNovo
        .substring(inicio, textoNovo.length - fim)
        .replaceAll(RegExp(r'\D'), '');

    final substituiuSelecao =
        antigo.selection.isValid && !antigo.selection.isCollapsed;

    if (textoAntigo.isEmpty || substituiuSelecao) {
      digitosTempo = escrito;
    } else if (textoNovo.length < textoAntigo.length) {
      // Apagar remove o último dígito escrito.
      if (digitosTempo.isNotEmpty) {
        digitosTempo =
            digitosTempo.substring(0, digitosTempo.length - 1);
      }
    } else {
      digitosTempo += escrito;
    }

    // No máximo 4 dígitos.
    if (digitosTempo.length > 4) {
      digitosTempo = digitosTempo.substring(0, 4);
    }

    if (digitosTempo.isEmpty) return TextEditingValue.empty;

    final total = digitosTempo.length;
    final minutos = total == 1
        ? '0$digitosTempo'
        : digitosTempo.substring(0, 2);
    final segundos = total > 2
        ? digitosTempo.substring(2).padRight(2, '0')
        : '00';

    // Depois de 2 dígitos, o cursor passa para os segundos.
    final cursor = total == 1 ? 2 : total + 1;

    return TextEditingValue(
      text: '$minutos:$segundos',
      selection: TextSelection.collapsed(offset: cursor),
    );
  }

  void comecarQuiz() {
    int perguntas = numeroPerguntas;

    if (perguntasPersonalizadas) {
      final numero = int.tryParse(
        perguntasController.text.trim(),
      );

      if (numero != null && numero > 100) {
        perguntasController.clear();
        mostrarAvisoPerguntas();
        return;
      }

      if (numero == null || numero < 1) {
        mostrarMensagem(
          'Introduz um número válido entre 1 e 100.',
        );
        return;
      }

      perguntas = numero;
    }

    if (materiaQuiz == 'Centrada' &&
        assuntoQuizController.text.trim().isEmpty) {
      mostrarMensagem('Indica o assunto do Quiz.');
      return;
    }

    final textoTempo = tempoQuizController.text.trim();

    if (textoTempo.isNotEmpty &&
        (!RegExp(r'^\d{2}:[0-5]\d$').hasMatch(textoTempo) ||
            textoTempo == '00:00')) {
      mostrarMensagem('Introduz o tempo no formato 00:00.');
      return;
    }

    setState(() {
      numeroPerguntas = perguntas;
    });

    mostrarMensagem(
      'Quiz configurado: $perguntas perguntas, '
      'dificuldade $dificuldadeQuiz, tipo $tipoPerguntas, '
      '${textoTempo.isEmpty ? 'sem limite de tempo' : 'tempo máximo $textoTempo'}.',
    );
  }

  void abrirBiblioteca() {
    if (widget.paginaBiblioteca) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const BibliotecaPage(),
      ),
    );
  }

  void abrirEstudar() {
    if (widget.paginaEstudar) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const EstudarPage(),
      ),
    );
  }

  void abrirQuiz() {
    if (widget.paginaQuiz) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const QuizPage(),
      ),
    );
  }

  void abrirFlashcards() {
    if (widget.paginaFlashcards) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LearnAIPage(
          paginaFlashcards: true,
        ),
      ),
    );
  }

  void abrirExercicios() {
    if (widget.paginaExercicios) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LearnAIPage(
          paginaExercicios: true,
        ),
      ),
    );
  }

  void abrirProgresso() {
    if (widget.paginaProgresso) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LearnAIPage(
          paginaProgresso: true,
        ),
      ),
    );
  }

  void abrirMapaMental() {
    if (widget.paginaMapaMental) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LearnAIPage(
          paginaMapaMental: true,
        ),
      ),
    );
  }

  void abrirDefinicoes() {
    if (widget.paginaDefinicoes) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LearnAIPage(
          paginaDefinicoes: true,
        ),
      ),
    );
  }

  void abrirFalarComIA() {
    if (widget.paginaIA) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FalarComIAPage(),
      ),
    );
  }

  Future<void> abrirTemporizador() async {
    if (widget.paginaTemporizador) return;

    final resultado = await Navigator.push<Map<String, int>>(
      context,
      MaterialPageRoute<Map<String, int>>(
        builder: (context) => TemporizadorPage(
          estudoInicial:
              configuracaoTemporizador?['estudoSegundos'] ?? 1500,
          pausaInicial:
              configuracaoTemporizador?['pausaSegundos'] ?? 300,
          repeticoesIniciais:
              configuracaoTemporizador?['repeticoes'] ?? 3,
        ),
      ),
    );

    if (!mounted || resultado == null) return;

    setState(() {
      configuracaoTemporizador = resultado;
      versaoCronometro++;
      larguraCronometro = 190;
      alturaCronometro = 130;
    });
  }

  void aplicarTemporizador() {
    final totalEstudo = estudoMinutos * 60 + estudoSegundos;
    final totalPausa = pausaMinutos * 60 + pausaSegundos;

    if (totalEstudo == 0) {
      mostrarMensagem('O tempo de estudo deve ser superior a zero.');
      return;
    }

    Navigator.pop(context, <String, int>{
      'estudoSegundos': totalEstudo,
      'pausaSegundos': totalPausa,
      'repeticoes': repeticoes,
    });
  }

  void resetarTemporizador() {
    setState(() {
      estudoMinutos = 25;
      estudoSegundos = 0;
      pausaMinutos = 5;
      pausaSegundos = 0;
      repeticoes = 3;
    });
  }

  void alterarTempo({
    required bool estudo,
    required bool minutos,
    required int valor,
  }) {
    setState(() {
      if (estudo) {
        if (minutos) {
          estudoMinutos = (estudoMinutos + valor).clamp(0, 99);
        } else {
          estudoSegundos = (estudoSegundos + valor).clamp(0, 59);
        }
      } else {
        if (minutos) {
          pausaMinutos = (pausaMinutos + valor).clamp(0, 99);
        } else {
          pausaSegundos = (pausaSegundos + valor).clamp(0, 59);
        }
      }
    });
  }

  void alterarRepeticoes(int valor) {
    setState(() {
      repeticoes = (repeticoes + valor).clamp(1, 99);
    });
  }

  String formatar(int valor) {
    return valor.toString().padLeft(2, '0');
  }

  Widget botaoSetaTempo({
    required bool cima,
    required VoidCallback onPressed,
    required double largura,
  }) {
    return SizedBox(
      width: largura,
      height: 32,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          foregroundColor: Colors.black,
          side: const BorderSide(
            color: Colors.black,
            width: 1.5,
          ),
          shape: const StadiumBorder(),
        ),
        onPressed: onPressed,
        child: Icon(
          cima ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
          size: 28,
        ),
      ),
    );
  }

  Widget colunaTempo({
    required bool estudo,
    required bool minutos,
    required int valor,
    required double largura,
    required bool compacto,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          minutos ? 'min.' : 'sec.',
          style: TextStyle(fontSize: compacto ? 18 : 24),
        ),
        SizedBox(height: compacto ? 10 : 20),
        botaoSetaTempo(
          cima: true,
          largura: largura,
          onPressed: () {
            alterarTempo(
              estudo: estudo,
              minutos: minutos,
              valor: 1,
            );
          },
        ),
        SizedBox(height: compacto ? 10 : 20),
        Text(
          formatar(valor),
          style: TextStyle(fontSize: compacto ? 38 : 55),
        ),
        SizedBox(height: compacto ? 10 : 20),
        botaoSetaTempo(
          cima: false,
          largura: largura,
          onPressed: () {
            alterarTempo(
              estudo: estudo,
              minutos: minutos,
              valor: -1,
            );
          },
        ),
      ],
    );
  }

  Widget painelTempo({
    required String titulo,
    required bool estudo,
    required int minutos,
    required int segundos,
    required double largura,
  }) {
    final bool compacto = largura < 250;
    final double larguraSetas = compacto ? 45 : 70;

    return SizedBox(
      width: largura,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            titulo,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: compacto ? 18 : 24,
            ),
          ),
          SizedBox(height: compacto ? 10 : 20),
          Container(
            width: largura,
            padding: EdgeInsets.symmetric(
              horizontal: compacto ? 8 : 15,
              vertical: compacto ? 15 : 25,
            ),
            decoration: BoxDecoration(
              color: panelColor,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: Colors.black,
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                colunaTempo(
                  estudo: estudo,
                  minutos: true,
                  valor: minutos,
                  largura: larguraSetas,
                  compacto: compacto,
                ),
                Text(
                  ':',
                  style: TextStyle(
                    fontSize: compacto ? 38 : 55,
                  ),
                ),
                colunaTempo(
                  estudo: estudo,
                  minutos: false,
                  valor: segundos,
                  largura: larguraSetas,
                  compacto: compacto,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget controloRepeticoes(bool compacto) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compacto ? 8 : 15,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: panelColor,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: Colors.black,
          width: 1.5,
        ),
      ),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        alignment: WrapAlignment.center,
        spacing: 5,
        children: [
          Text(
            'Número de repetições:',
            style: TextStyle(fontSize: compacto ? 16 : 22),
          ),
          IconButton(
            onPressed: () => alterarRepeticoes(-1),
            icon: const Icon(Icons.chevron_left, size: 28),
          ),
          Text(
            '$repeticoes',
            style: TextStyle(fontSize: compacto ? 18 : 22),
          ),
          IconButton(
            onPressed: () => alterarRepeticoes(1),
            icon: const Icon(Icons.chevron_right, size: 28),
          ),
        ],
      ),
    );
  }

  Widget buildTemporizador() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double larguraDisponivel = constraints.maxWidth;
        final double alturaDisponivel = constraints.maxHeight;

        final bool vertical = larguraDisponivel < 650;

        final double larguraConteudo = vertical ? 300 : 650;
        final double alturaConteudo = vertical ? 1050 : 650;

        final double escalaLargura =
            larguraDisponivel / larguraConteudo;

        final double escalaAltura =
            alturaDisponivel / alturaConteudo;

        final double escala = math.min(
          1.0,
          math.min(escalaLargura, escalaAltura),
        );

        return Center(
          child: SizedBox(
            width: larguraConteudo * escala,
            height: alturaConteudo * escala,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.center,
              child: SizedBox(
                width: larguraConteudo,
                height: alturaConteudo,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: vertical ? 15 : 50,
                      runSpacing: 25,
                      children: [
                        painelTempo(
                          titulo: 'Tempo de estudo',
                          estudo: true,
                          minutos: estudoMinutos,
                          segundos: estudoSegundos,
                          largura: 270,
                        ),
                        painelTempo(
                          titulo: 'Tempo de pausa',
                          estudo: false,
                          minutos: pausaMinutos,
                          segundos: pausaSegundos,
                          largura: 270,
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    controloRepeticoes(false),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: 270,
                      height: 80,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: panelColor,
                          foregroundColor: Colors.black,
                          side: const BorderSide(
                            color: Colors.black,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        onPressed: aplicarTemporizador,
                        child: const Text(
                          'Aplicar',
                          style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: 110,
                      height: 35,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                          ),
                          backgroundColor: panelColor,
                          foregroundColor: Colors.black,
                          elevation: 0,
                          side: const BorderSide(
                            color: Colors.black,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: resetarTemporizador,
                        icon: const Icon(
                          Icons.restart_alt,
                          size: 19,
                        ),
                        label: const Text(
                          'Reset',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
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

  Widget buildEstudar() {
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
                    'Estudar',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: compacto ? 23 : 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Escolhe como queres estudar a tua matéria.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 25),
                  caixaConfiguracao(
                    titulo: 'Documentos de estudo',
                    conteudo: Center(
                      child: Text(
                        ficheirosSelecionados.isEmpty
                            ? 'Nenhum documento selecionado.'
                            : '${ficheirosSelecionados.length} documentos selecionados',
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixaConfiguracao(
                    titulo: 'Modo de estudo',
                    conteudo: Column(
                      children: [
                        opcaoSelecionavel(
                          titulo: 'Explicação',
                          descricao: 'Explicação detalhada da matéria.',
                          selecionado: modoEstudo == 'Explicação',
                          onPressed: () {
                            setState(() {
                              modoEstudo = 'Explicação';
                            });
                          },
                        ),
                        opcaoSelecionavel(
                          titulo: 'Resumo',
                          descricao: 'Resumo dos pontos principais.',
                          selecionado: modoEstudo == 'Resumo',
                          onPressed: () {
                            setState(() {
                              modoEstudo = 'Resumo';
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixaConfiguracao(
                    titulo: 'Tipo de estudo',
                    conteudo: Column(
                      children: [
                        opcaoSelecionavel(
                          titulo: 'Estudo Geral',
                          descricao: 'Toda a matéria dos documentos.',
                          selecionado: tipoEstudo == 'Estudo Geral',
                          onPressed: () {
                            setState(() {
                              tipoEstudo = 'Estudo Geral';
                            });
                          },
                        ),
                        opcaoSelecionavel(
                          titulo: 'Estudo Centrado',
                          descricao: 'Um assunto específico.',
                          selecionado: tipoEstudo == 'Estudo Centrado',
                          onPressed: () {
                            setState(() {
                              tipoEstudo = 'Estudo Centrado';
                            });
                          },
                        ),
                        if (tipoEstudo == 'Estudo Centrado')
                          TextField(
                            controller: temaController,
                            decoration: InputDecoration(
                              labelText: traduzir('Assunto a estudar'),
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
                      onPressed: () {
                        if (tipoEstudo == 'Estudo Centrado' &&
                            temaController.text.trim().isEmpty) {
                          mostrarMensagem('Indica o assunto a estudar.');
                          return;
                        }

                        mostrarMensagem(
                          '$tipoEstudo - $modoEstudo selecionado.',
                        );
                      },
                      icon: const Icon(Icons.play_arrow),
                      label: const FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Começar a estudar',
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

  Widget buildQuiz() {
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
                    'Quiz',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: compacto ? 23 : 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Configura o questionário que queres realizar.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 25),
                  caixaConfiguracao(
                    titulo: 'Documentos selecionados',
                    conteudo: Text(
                      ficheirosSelecionados.isEmpty
                          ? 'Nenhum documento selecionado.'
                          : '${ficheirosSelecionados.length} documentos selecionados',
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixaConfiguracao(
                    titulo: 'Número de perguntas',
                    conteudo: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            ...[5, 10, 15, 20, 30].map((numero) {
                              final selecionado =
                                  !perguntasPersonalizadas &&
                                  numeroPerguntas == numero;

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
                                    numeroPerguntas = numero;
                                    perguntasPersonalizadas = false;
                                  });
                                },
                              );
                            }),
                            ChoiceChip(
                              label: const Text('Personalizado'),
                              selected: perguntasPersonalizadas,
                              selectedColor: circleColor,
                              backgroundColor: backgroundColor,
                              side: BorderSide(
                                color: perguntasPersonalizadas
                                    ? Colors.black
                                    : Colors.black26,
                                width: perguntasPersonalizadas ? 2 : 1,
                              ),
                              onSelected: (_) {
                                setState(() {
                                  perguntasPersonalizadas = true;
                                  perguntasController.text = '$numeroPerguntas';
                                });
                              },
                            ),
                          ],
                        ),
                        if (perguntasPersonalizadas) ...[
                          const SizedBox(height: 15),
                          TextField(
                            controller: perguntasController,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(6),
                            ],
                            decoration: InputDecoration(
                              labelText: traduzir('Número de perguntas'),
                              hintText: traduzir('Entre 1 e 100'),
                              filled: true,
                              fillColor: backgroundColor,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            onChanged: validarPerguntasPersonalizadas,
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixaConfiguracao(
                    titulo: 'Tempo máximo',
                    conteudo: TextField(
                      controller: tempoQuizController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        TextInputFormatter.withFunction(formatarTempo),
                      ],
                      decoration: InputDecoration(
                        labelText: traduzir('Tempo (minutos:segundos)'),
                        hintText: traduzir('00:00'),
                        helperText: traduzir('Deixa vazio para não ter limite.'),
                        filled: true,
                        fillColor: backgroundColor,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixaConfiguracao(
                    titulo: 'Dificuldade',
                    conteudo: Column(
                      children: ['Fácil', 'Média', 'Difícil'].map((nivel) {
                        return opcaoSelecionavel(
                          titulo: nivel,
                          descricao: 'Perguntas de dificuldade $nivel.',
                          selecionado: dificuldadeQuiz == nivel,
                          onPressed: () {
                            setState(() {
                              dificuldadeQuiz = nivel;
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixaConfiguracao(
                    titulo: 'Tipo de perguntas',
                    conteudo: Column(
                      children: [
                        'Escolha múltipla',
                        'Verdadeiro/Falso',
                        'Perguntas por escrito',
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
                          case 'Perguntas por escrito':
                            descricao =
                                'Escreve a tua própria resposta à pergunta.';
                            break;
                          default:
                            descricao =
                                'Combinação dos três tipos de perguntas.';
                        }

                        return opcaoSelecionavel(
                          titulo: tipo,
                          descricao: descricao,
                          selecionado: tipoPerguntas == tipo,
                          onPressed: () {
                            setState(() {
                              tipoPerguntas = tipo;
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  caixaConfiguracao(
                    titulo: 'Matéria do Quiz',
                    conteudo: Column(
                      children: [
                        opcaoSelecionavel(
                          titulo: 'Geral',
                          descricao: 'Toda a matéria selecionada.',
                          selecionado: materiaQuiz == 'Geral',
                          onPressed: () {
                            setState(() {
                              materiaQuiz = 'Geral';
                            });
                          },
                        ),
                        opcaoSelecionavel(
                          titulo: 'Centrada',
                          descricao: 'Um assunto específico.',
                          selecionado: materiaQuiz == 'Centrada',
                          onPressed: () {
                            setState(() {
                              materiaQuiz = 'Centrada';
                            });
                          },
                        ),
                        if (materiaQuiz == 'Centrada')
                          TextField(
                            controller: assuntoQuizController,
                            decoration: InputDecoration(
                              labelText: traduzir('Assunto do Quiz'),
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
                      onPressed: comecarQuiz,
                      icon: const Icon(Icons.play_arrow),
                      label: const FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Começar Quiz',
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

  void fecharCronometro() {
    setState(() {
      configuracaoTemporizador = null;
    });
  }

  void abrirSelecionarIA() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SelecionarIAPage(),
      ),
    );
  }

  Future<void> abrirEditarPerfil() async {
    final novoNome = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(
        builder: (context) => EditarPerfilPage(
          nomeAtual: nomeUtilizador,
        ),
      ),
    );

    if (!mounted || novoNome == null) return;

    setState(() {
      nomeUtilizador = novoNome;
    });

    mostrarMensagem('Perfil atualizado com sucesso!');
  }

  Future<void> adicionarFicheiro() async {
    final controller = TextEditingController();

    final nome = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: panelColor,
          title: const Text('Adicionar documento'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: InputDecoration(
              labelText: traduzir('Nome do ficheiro'),
              hintText: traduzir('Exemplo: Matemática.pdf'),
              border: OutlineInputBorder(),
            ),
            onSubmitted: (value) {
              Navigator.pop(dialogContext, value.trim());
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text(
                'Cancelar',
                style: TextStyle(color: Colors.black),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor,
                foregroundColor: Colors.black,
              ),
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                  controller.text.trim(),
                );
              },
              child: const Text('Adicionar'),
            ),
          ],
        );
      },
    );

    controller.dispose();

    if (!mounted || nome == null || nome.isEmpty) return;

    if (ficheiros.contains(nome)) {
      mostrarMensagem('Já existe um ficheiro com esse nome.');
      return;
    }

    setState(() {
      ficheiros.add(nome);
    });
  }

  void selecionarFicheiro(String nome, bool selecionado) {
    setState(() {
      if (selecionado) {
        ficheirosSelecionados.add(nome);
      } else {
        ficheirosSelecionados.remove(nome);
      }
    });
  }

  void selecionarTodos() {
    setState(() {
      if (ficheirosSelecionados.length == ficheiros.length) {
        ficheirosSelecionados.clear();
      } else {
        ficheirosSelecionados
          ..clear()
          ..addAll(ficheiros);
      }
    });
  }

  void removerFicheiro(String nome) {
    setState(() {
      ficheiros.remove(nome);
      ficheirosSelecionados.remove(nome);
    });
  }

  void enviarMensagem() {
    final mensagem = messageController.text.trim();

    if (mensagem.isEmpty) return;

    mostrarMensagem('Mensagem: $mensagem');
    messageController.clear();
  }

  Widget menuCircle(
    IconData icon,
    String texto, {
    required bool compact,
    bool rotated = false,
    bool selected = false,
    VoidCallback? onPressed,
  }) {
    final double size = compact ? 36 : 60;
    final String rotulo = traduzir(texto);

    return Tooltip(
      message: rotulo.replaceAll('\n', ' '),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed ??
                  () {
                    mostrarMensagem(
                      rotulo.replaceAll('\n', ' '),
                    );
                  },
              customBorder: const CircleBorder(),
              child: Ink(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  color: circleColor,
                  shape: BoxShape.circle,
                  border: selected
                      ? Border.all(
                          color: Colors.black,
                          width: 3,
                        )
                      : null,
                ),
                child: Center(
                  child: Transform.rotate(
                    angle: rotated ? math.pi : 0,
                    child: Icon(
                      icon,
                      size: compact ? 20 : 30,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (!compact) ...[
            const SizedBox(height: 8),
            SizedBox(
              width: 100,
              child: Text(
                rotulo,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                  fontWeight: selected
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget menuGrid({
    required bool isLeft,
    required bool compact,
  }) {
    final List<Widget> items = isLeft
        ? [
            menuCircle(
              Icons.menu_book,
              'Biblioteca',
              compact: compact,
              selected: widget.paginaBiblioteca,
              onPressed: abrirBiblioteca,
            ),
            menuCircle(
              Icons.school,
              'Estudar',
              compact: compact,
              selected: widget.paginaEstudar,
              onPressed: abrirEstudar,
            ),
            menuCircle(
              Icons.quiz,
              'Quiz',
              compact: compact,
              selected: widget.paginaQuiz,
              onPressed: abrirQuiz,
            ),
            menuCircle(
              Icons.timer_outlined,
              'Temporizador',
              compact: compact,
              selected: widget.paginaTemporizador,
              onPressed: abrirTemporizador,
            ),
            menuCircle(
              Icons.settings,
              'Definições',
              compact: compact,
              selected: widget.paginaDefinicoes,
              onPressed: abrirDefinicoes,
            ),
          ]
        : [
            menuCircle(
              Icons.style,
              'Flashcards',
              compact: compact,
              rotated: true,
              selected: widget.paginaFlashcards,
              onPressed: abrirFlashcards,
            ),
            menuCircle(
              Icons.bar_chart,
              'Consultar\nProgresso',
              compact: compact,
              selected: widget.paginaProgresso,
              onPressed: abrirProgresso,
            ),
            menuCircle(
              Icons.psychology,
              'Falar com IA',
              compact: compact,
              selected: widget.paginaIA,
              onPressed: abrirFalarComIA,
            ),
            menuCircle(
              Icons.description,
              'Exercícios',
              compact: compact,
              selected: widget.paginaExercicios,
              onPressed: abrirExercicios,
            ),
            menuCircle(
              Icons.map,
              'Mapa Mental',
              compact: compact,
              selected: widget.paginaMapaMental,
              onPressed: abrirMapaMental,
            ),
          ];

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight,
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: compact
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        for (final item in items)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                            ),
                            child: item,
                          ),
                      ],
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                          ),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                            children: [
                              items[0],
                              items[1],
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                          ),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                            children: [
                              items[2],
                              items[3],
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                          ),
                          child: Center(
                            child: items[4],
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

  Widget buildAccountButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Expanded(
            flex: 6,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.zero,
                backgroundColor: buttonColor,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CriarContaPage(),
                  ),
                );
              },
              child: const FittedBox(
                fit: BoxFit.scaleDown,
                child: Text('Criar Conta'),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 4,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.zero,
                backgroundColor: buttonColor,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginPage(),
                  ),
                );
              },
              child: const Text('Login'),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildProfileButton({
    required bool compact,
  }) {
    final double size = compact ? 36 : 50;

    return Tooltip(
      message: traduzir('Editar Perfil'),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: abrirEditarPerfil,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: size,
                  height: size,
                  decoration: const BoxDecoration(
                    color: circleColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.person,
                    size: compact ? 22 : 30,
                    color: Colors.black,
                  ),
                ),
                if (!compact) ...[
                  const SizedBox(height: 6),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 160),
                    child: Text(
                      nomeUtilizador,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildPanel({
    required bool isLeft,
    required bool compact,
    required double width,
  }) {
    final radius = BorderRadius.only(
      topRight: isLeft
          ? const Radius.circular(20)
          : Radius.zero,
      bottomRight: isLeft
          ? const Radius.circular(20)
          : Radius.zero,
      topLeft: !isLeft
          ? const Radius.circular(20)
          : Radius.zero,
      bottomLeft: !isLeft
          ? const Radius.circular(20)
          : Radius.zero,
    );

    final bool mostrarPerfil =
        widget.paginaIA ||
        widget.paginaBiblioteca ||
        widget.paginaTemporizador ||
        widget.paginaEstudar ||
        widget.paginaQuiz ||
        widget.paginaFlashcards ||
        widget.paginaExercicios ||
        widget.paginaProgresso ||
        widget.paginaMapaMental ||
        widget.paginaDefinicoes;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      width: width,
      height: double.infinity,
      decoration: BoxDecoration(
        color: panelColor,
        borderRadius: radius,
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Column(
          children: [
            SizedBox(
              height: compact
                  ? 60
                  : isLeft
                      ? 70
                      : mostrarPerfil
                          ? 105
                          : 70,
              child: isLeft
                  ? Center(
                      child: compact
                          ? const Icon(
                              Icons.menu,
                              size: 24,
                              color: Colors.black,
                            )
                          : const Text(
                              'LearnAI',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                    )
                  : mostrarPerfil
                      ? Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding: EdgeInsets.only(
                              top: 8,
                              right: compact ? 4 : 0,
                            ),
                            child: buildProfileButton(
                              compact: compact,
                            ),
                          ),
                        )
                      : compact
                          ? const Center(
                              child: Icon(
                                Icons.account_circle_outlined,
                                size: 24,
                                color: Colors.black,
                              ),
                            )
                          : Center(
                              child: buildAccountButtons(),
                            ),
            ),
            Expanded(
              child: menuGrid(
                isLeft: isLeft,
                compact: compact,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget arrowButton({
    required bool isLeft,
    required bool minimized,
  }) {
    final icon = isLeft
        ? (minimized
            ? Icons.arrow_forward
            : Icons.arrow_back)
        : (minimized
            ? Icons.arrow_back
            : Icons.arrow_forward);

    return SizedBox(
      width: 30,
      height: 40,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: panelColor,
          foregroundColor: Colors.black,
          elevation: 0,
          side: const BorderSide(
            color: Colors.black,
            width: 1.5,
          ),
          shape: const StadiumBorder(),
        ),
        onPressed: () {
          setState(() {
            if (isLeft) {
              leftMinimized = !leftMinimized;
            } else {
              rightMinimized = !rightMinimized;
            }
          });
        },
        child: Icon(
          icon,
          size: 18,
          color: Colors.black,
        ),
      ),
    );
  }

  Widget buildMessageBar() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final narrow = constraints.maxWidth < 220;

        return Container(
          height: 60,
          decoration: BoxDecoration(
            color: panelColor,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: const Color.fromARGB(255, 75, 75, 75),
            ),
          ),
          child: Row(
            children: [
              if (!narrow)
                IconButton(
                  onPressed: () {
                    mostrarMensagem('Adicionar ficheiro');
                  },
                  icon: const Icon(
                    Icons.add,
                    color: Colors.black,
                  ),
                ),
              SizedBox(width: narrow ? 8 : 4),
              Expanded(
                child: TextField(
                  controller: messageController,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  ),
                  cursorColor: Colors.black,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => enviarMensagem(),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    hintText: traduzir(
                      narrow ? 'Mensagem...' : 'Enviar mensagem ao LearnAI',
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Material(
                  color: circleColor,
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: enviarMensagem,
                    child: const SizedBox(
                      width: 40,
                      height: 40,
                      child: Icon(
                        Icons.arrow_upward,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildBiblioteca() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool estreito = constraints.maxWidth < 420;

        return Padding(
          padding: EdgeInsets.all(estreito ? 12 : 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Biblioteca',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Seleciona os documentos que queres utilizar para estudar.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 25),
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 10,
                runSpacing: 10,
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: panelColor,
                      foregroundColor: Colors.black,
                      side: const BorderSide(
                        color: Colors.black54,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: adicionarFicheiro,
                    icon: const Icon(Icons.add),
                    label: const Text('Adicionar ficheiro'),
                  ),
                  if (ficheiros.isNotEmpty)
                    TextButton(
                      onPressed: selecionarTodos,
                      child: Text(
                        ficheirosSelecionados.length == ficheiros.length
                            ? 'Desmarcar todos'
                            : 'Selecionar todos',
                        style: const TextStyle(color: Colors.black),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ficheiros.isEmpty
                    ? const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.folder_open,
                              size: 65,
                              color: Colors.black54,
                            ),
                            SizedBox(height: 15),
                            Text(
                              'Ainda não existem documentos.',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 16),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Adiciona um documento para começar.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.black54),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: ficheiros.length,
                        itemBuilder: (context, index) {
                          final nome = ficheiros[index];
                          final selecionado =
                              ficheirosSelecionados.contains(nome);

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Container(
                              decoration: BoxDecoration(
                                color: panelColor,
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: selecionado
                                      ? Colors.black
                                      : Colors.black26,
                                  width: selecionado ? 2 : 1,
                                ),
                              ),
                              child: CheckboxListTile(
                                value: selecionado,
                                activeColor: Colors.black,
                                checkColor: Colors.white,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                onChanged: (value) {
                                  selecionarFicheiro(
                                    nome,
                                    value ?? false,
                                  );
                                },
                                title: Text(
                                  nome,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                secondary: IconButton(
                                  tooltip: traduzir('Remover ficheiro'),
                                  onPressed: () => removerFicheiro(nome),
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: panelColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  '${ficheirosSelecionados.length} de ${ficheiros.length} documentos selecionados',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildCentralArea() {
    return Expanded(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding = math.min(
            35.0,
            math.max(4.0, constraints.maxWidth * 0.06),
          );

          if (widget.paginaDefinicoes) {
            return DefinicoesPage(
              nomeUtilizador: nomeUtilizador,
              onEditarPerfil: abrirEditarPerfil,
              onSelecionarIA: abrirSelecionarIA,
            );
          }

          if (widget.paginaMapaMental) {
            return const MapaMentalPage();
          }

          if (widget.paginaProgresso) {
            return const ConsultarProgressoPage();
          }

          if (widget.paginaExercicios) {
            return ExerciciosPage(
              documentosSelecionados: ficheirosSelecionados.length,
            );
          }

          if (widget.paginaFlashcards) {
            return const FlashcardsPage();
          }

          if (widget.paginaQuiz) {
            return buildQuiz();
          }

          if (widget.paginaEstudar) {
            return buildEstudar();
          }

          if (widget.paginaTemporizador) {
            return buildTemporizador();
          }

          if (widget.paginaBiblioteca) {
            return buildBiblioteca();
          }

          return Padding(
            padding: EdgeInsets.only(
              left: horizontalPadding,
              right: horizontalPadding,
              bottom: 25,
            ),
            child: Stack(
              children: [
                Positioned(
                  bottom: 75,
                  left: 0,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: panelColor,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      side: const BorderSide(
                        color: Color.fromARGB(255, 75, 75, 75),
                        width: 1,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: abrirSelecionarIA,
                    icon: const Icon(
                      Icons.smart_toy_outlined,
                      size: 20,
                    ),
                    label: const Text('Selecionar IA'),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: buildMessageBar(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void atualizarDimensoesCronometro() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || configuracaoTemporizador == null) return;

      final renderObject =
          chaveCronometro.currentContext?.findRenderObject();

      if (renderObject is! RenderBox || !renderObject.hasSize) return;

      final novaLargura = renderObject.size.width;
      final novaAltura = renderObject.size.height;

      if ((novaLargura - larguraCronometro).abs() > 1 ||
          (novaAltura - alturaCronometro).abs() > 1) {
        setState(() {
          larguraCronometro = novaLargura;
          alturaCronometro = novaAltura;
        });
      }
    });
  }

  Widget buildCronometroFlutuante(BoxConstraints constraints) {
    if (configuracaoTemporizador == null) {
      return const SizedBox.shrink();
    }

    atualizarDimensoesCronometro();

    final double larguraDisponivel = constraints.maxWidth;
    final double alturaDisponivel = constraints.maxHeight;

    final double limiteX =
        math.max(0.0, larguraDisponivel - larguraCronometro);

    final double limiteY =
        math.max(0.0, alturaDisponivel - alturaCronometro);

    final double posicaoX = posicaoCronometro.dx.clamp(0.0, limiteX);
    final double posicaoY = posicaoCronometro.dy.clamp(0.0, limiteY);

    return Positioned(
      left: posicaoX,
      top: posicaoY,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            posicaoCronometro = Offset(
              (posicaoCronometro.dx + details.delta.dx).clamp(
                0.0,
                limiteX,
              ),
              (posicaoCronometro.dy + details.delta.dy).clamp(
                0.0,
                limiteY,
              ),
            );
          });
        },
        onPanEnd: (_) {
          setState(() {
            posicaoCronometro = Offset(
              posicaoCronometro.dx.clamp(0.0, limiteX),
              posicaoCronometro.dy.clamp(0.0, limiteY),
            );
          });
        },
        child: KeyedSubtree(
          key: chaveCronometro,
          child: CronometroPopup(
            key: ValueKey(versaoCronometro),
            estudoSegundos:
                configuracaoTemporizador!['estudoSegundos']!,
            pausaSegundos:
                configuracaoTemporizador!['pausaSegundos']!,
            repeticoes:
                configuracaoTemporizador!['repeticoes']!,
            onFechar: fecharCronometro,
            onTrocarTempo: abrirTemporizador,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenWidth = constraints.maxWidth;
            final smallScreen = screenWidth < 800;

            final expandedWidth = math.min(
              250.0,
              math.max(210.0, screenWidth * 0.23),
            );

            final compactWidth = smallScreen ? 58.0 : 76.0;
            final minimizedWidth = smallScreen ? 46.0 : 76.0;

            final leftCompact = smallScreen || leftMinimized;
            final rightCompact = smallScreen || rightMinimized;

            final leftWidth = leftMinimized
                ? minimizedWidth
                : smallScreen
                    ? compactWidth
                    : expandedWidth;

            final rightWidth = rightMinimized
                ? minimizedWidth
                : smallScreen
                    ? compactWidth
                    : expandedWidth;

            return Stack(
              children: [
                Row(
                  children: [
                    buildPanel(
                      isLeft: true,
                      compact: leftCompact,
                      width: leftWidth,
                    ),
                    arrowButton(
                      isLeft: true,
                      minimized: leftMinimized,
                    ),
                    buildCentralArea(),
                    arrowButton(
                      isLeft: false,
                      minimized: rightMinimized,
                    ),
                    buildPanel(
                      isLeft: false,
                      compact: rightCompact,
                      width: rightWidth,
                    ),
                  ],
                ),
                if (configuracaoTemporizador != null)
                  buildCronometroFlutuante(constraints),
              ],
            );
          },
        ),
      ),
    );
  }
}