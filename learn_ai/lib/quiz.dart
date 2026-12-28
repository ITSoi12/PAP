import 'package:flutter/material.dart';
import 'main.dart';

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const LearnAIPage(
      paginaQuiz: true,
    );
  }
}