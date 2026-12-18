import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'login.dart';
import 'criar_conta.dart';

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
  const LearnAIPage({super.key});

  @override
  State<LearnAIPage> createState() => _LearnAIPageState();
}

class _LearnAIPageState extends State<LearnAIPage> {
  bool leftMinimized = false;
  bool rightMinimized = false;

  late TextEditingController messageController;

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

  void showButtonMessage(String name) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$name selecionado'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void sendMessage() {
    final message = messageController.text.trim();

    if (message.isEmpty) return;

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Mensagem: $message'),
        duration: const Duration(seconds: 2),
      ),
    );

    messageController.clear();
  }

  Widget menuCircle(
    IconData icon,
    String text, {
    required bool compact,
    bool rotated = false,
  }) {
    final double size = compact ? 36 : 60;

    return Tooltip(
      message: text.replaceAll('\n', ' '),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                showButtonMessage(
                  text.replaceAll('\n', ' '),
                );
              },
              customBorder: const CircleBorder(),
              child: Ink(
                width: size,
                height: size,
                decoration: const BoxDecoration(
                  color: circleColor,
                  shape: BoxShape.circle,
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
                text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black,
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
    final items = isLeft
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
              padding: const EdgeInsets.symmetric(
                vertical: 20,
              ),
              child: compact
                  ? Column(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceEvenly,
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
                      mainAxisAlignment:
                          MainAxisAlignment.spaceEvenly,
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
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
      ),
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
              height: compact ? 55 : 70,
              child: Center(
                child: compact
                    ? Icon(
                        isLeft
                            ? Icons.menu
                            : Icons.account_circle_outlined,
                        size: 24,
                        color: Colors.black,
                      )
                    : isLeft
                        ? const Text(
                            'LearnAI',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          )
                        : buildAccountButtons(),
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
    required bool smallScreen,
  }) {
    final IconData icon = isLeft
        ? (minimized
            ? Icons.arrow_forward
            : Icons.arrow_back)
        : (minimized
            ? Icons.arrow_back
            : Icons.arrow_forward);

    return SizedBox(
      width: smallScreen ? 26 : 30,
      height: 40,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: panelColor,
          foregroundColor: panelColor,
          side: const BorderSide(
            color: panelColor,
            width: 1.5,
          ),
          shape: const StadiumBorder(),
          elevation: 0,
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
        final bool narrow = constraints.maxWidth < 220;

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
              if (!narrow) ...[
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {
                    showButtonMessage('Adicionar ficheiro');
                  },
                  tooltip: 'Adicionar ficheiro',
                  icon: const Icon(
                    Icons.add,
                    color: Colors.black,
                    size: 24,
                  ),
                ),
              ],
              SizedBox(
                width: narrow ? 12 : 4,
              ),
              Expanded(
                child: TextField(
                  controller: messageController,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                  ),
                  cursorColor: Colors.black,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) {
                    sendMessage();
                  },
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    hintText: narrow
                        ? 'Mensagem...'
                        : 'Enviar mensagem ao LearnAI',
                    hintStyle: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: sendMessage,
                    customBorder: const CircleBorder(),
                    child: Ink(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: circleColor,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.arrow_upward,
                          color: Colors.black,
                          size: 23,
                        ),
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
          final double availableWidth = constraints.maxWidth;

          final double horizontalPadding = math.min(
            35,
            math.max(
              4,
              availableWidth * 0.06,
            ),
          );

          return Padding(
            padding: EdgeInsets.only(
              left: horizontalPadding,
              right: horizontalPadding,
              bottom: 25,
            ),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: buildMessageBar(),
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
            final double screenWidth = constraints.maxWidth;

            final bool smallScreen = screenWidth < 800;

            final double expandedWidth = math.min(
              250,
              math.max(
                210,
                screenWidth * 0.23,
              ),
            );

            final double compactWidth = smallScreen ? 58 : 76;

            final double minimizedWidth = smallScreen ? 46 : 76;

            final bool leftCompact =
                smallScreen || leftMinimized;

            final bool rightCompact =
                smallScreen || rightMinimized;

            final double leftWidth = leftMinimized
                ? minimizedWidth
                : smallScreen
                    ? compactWidth
                    : expandedWidth;

            final double rightWidth = rightMinimized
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
                  smallScreen: smallScreen,
                ),
                buildCentralArea(),
                arrowButton(
                  isLeft: false,
                  minimized: rightMinimized,
                  smallScreen: smallScreen,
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