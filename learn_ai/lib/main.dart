import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'login.dart';
import 'criar_conta.dart';
import 'falar_com_ia.dart';
import 'editar_perfil.dart';
import 'selecionar_ia.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LearnAIPage(),
    );
  }
}

class LearnAIPage extends StatefulWidget {
  final bool paginaIA;

  const LearnAIPage({
    super.key,
    this.paginaIA = false,
  });

  @override
  State<LearnAIPage> createState() => _LearnAIPageState();
}

class _LearnAIPageState extends State<LearnAIPage> {
  bool leftMinimized = false;
  bool rightMinimized = false;

  String nomeUtilizador = 'Utilizador';

  late final TextEditingController messageController;

  static const Color backgroundColor =
      Color.fromARGB(255, 235, 235, 235);

  static const Color panelColor =
      Color.fromARGB(255, 200, 209, 217);

  static const Color circleColor =
      Color.fromARGB(255, 180, 180, 180);

  static const Color buttonColor =
      Color.fromARGB(255, 166, 166, 166);

  @override
  void initState() {
    super.initState();
    messageController = TextEditingController();
  }

  @override
  void dispose() {
    messageController.dispose();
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

  void abrirFalarComIA() {
    if (widget.paginaIA) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const FalarComIAPage(),
      ),
    );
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

    return Tooltip(
      message: texto.replaceAll('\n', ' '),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed ??
                  () {
                    mostrarMensagem(
                      texto.replaceAll('\n', ' '),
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
                texto,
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
            ),
            menuCircle(
              Icons.school,
              'Estudar',
              compact: compact,
            ),
            menuCircle(
              Icons.quiz,
              'Quiz',
              compact: compact,
            ),
            menuCircle(
              Icons.timer_outlined,
              'Temporizador',
              compact: compact,
            ),
            menuCircle(
              Icons.settings,
              'Definições',
              compact: compact,
            ),
          ]
        : [
            menuCircle(
              Icons.style,
              'Flashcards',
              compact: compact,
              rotated: true,
            ),
            menuCircle(
              Icons.bar_chart,
              'Consultar\nProgresso',
              compact: compact,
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
            ),
            menuCircle(
              Icons.map,
              'Mapa Mental',
              compact: compact,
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
      message: 'Editar Perfil',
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
                    constraints: const BoxConstraints(
                      maxWidth: 160,
                    ),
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
                      : widget.paginaIA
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
                  : widget.paginaIA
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
                    hintText: narrow
                        ? 'Mensagem...'
                        : 'Enviar mensagem ao LearnAI',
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

  Widget buildCentralArea() {
    return Expanded(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding = math.min(
            35.0,
            math.max(4.0, constraints.maxWidth * 0.06),
          );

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

            return Row(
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
            );
          },
        ),
      ),
    );
  }
}