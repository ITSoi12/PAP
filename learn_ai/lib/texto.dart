import 'package:flutter/material.dart' as m;

// Idioma da aplicação: 'pt' ou 'en'.
final m.ValueNotifier<String> idioma = m.ValueNotifier<String>('pt');

const Map<String, String> _ingles = <String, String>{
  'Ainda não realizaste nenhum Quiz.': 'You haven\'t taken any quiz yet.',
  'Valores de exemplo': 'Sample values',
  'Média dos Quizzes': 'Quiz average',
  'Consultar Progresso': 'Check Progress',
  'Acompanha a tua evolução no estudo.': 'Track your study progress.',
  'Resumo': 'Summary',
  'Tempo de estudo': 'Study time',
  'Quizzes realizados': 'Quizzes taken',
  'Flashcards estudados': 'Flashcards studied',
  'Exercícios feitos': 'Exercises done',
  'Aproveitamento nos Quizzes': 'Quiz performance',
  'Atividade recente': 'Recent activity',
  'Ainda não existem atividades.': 'There is no activity yet.',
  'Preenche todos os campos.': 'Fill in all fields.',
  'Introduz um email válido.': 'Enter a valid email.',
  'A palavra-passe deve ter pelo menos 8 caracteres.': 'The password must have at least 8 characters.',
  'As palavras-passe não coincidem.': 'The passwords do not match.',
  'Sistema de registo ainda não configurado.': 'Sign-up is not set up yet.',
  'Criar Conta': 'Create Account',
  'Criar Conta LearnAI': 'Create LearnAI Account',
  'Nome': 'Name',
  'Palavra-passe': 'Password',
  'Confirmar palavra-passe': 'Confirm password',
  'Já tens conta?': 'Already have an account?',
  'Iniciar sessão': 'Sign in',
  'Sessão terminada': 'Session finished',
  'Tempo de pausa': 'Break time',
  'Pausar': 'Pause',
  'Continuar': 'Continue',
  'Reiniciar': 'Restart',
  'Trocar tempo': 'Switch time',
  'Terminado': 'Finished',
  'Estudo': 'Study',
  'Pausa': 'Break',
  'Expandir': 'Expand',
  'Minimizar': 'Minimise',
  'Fechar': 'Close',
  'Todas as repetições concluídas': 'All repetitions completed',
  'Definições': 'Settings',
  'Gere a tua conta e a aplicação.': 'Manage your account and the app.',
  'Conta': 'Account',
  'Editar Perfil': 'Edit Profile',
  'Inteligência Artificial': 'Artificial Intelligence',
  'Selecionar IA': 'Select AI',
  'Aparência': 'Appearance',
  'Modo escuro': 'Dark mode',
  'Idioma': 'Language',
  'Sobre': 'About',
  'LearnAI: aplicação de apoio ao estudo com IA.': 'LearnAI: an AI study support app.',
  'Introduz um nome válido.': 'Enter a valid name.',
  'Nome de utilizador': 'Username',
  'Guardar alterações': 'Save changes',
  'Utilizador': 'User',
  'Média': 'Medium',
  'Misto': 'Mixed',
  'Geral': 'General',
  'Aviso': 'Warning',
  'O número máximo permitido é de 100 exercícios.': 'The maximum allowed is 100 exercises.',
  'Introduz um número válido entre 1 e 100.': 'Enter a valid number from 1 to 100.',
  'Centrada': 'Focused',
  'Indica o assunto dos exercícios.': 'Enter the topic of the exercises.',
  'Os exercícios foram gerados': 'The exercises have been generated',
  'Exercícios': 'Exercises',
  'Configura os exercícios que queres realizar.': 'Set up the exercises you want to do.',
  'Documentos selecionados': 'Selected documents',
  'Nenhum documento selecionado.': 'No document selected.',
  'Número de exercícios': 'Number of exercises',
  'Personalizado': 'Custom',
  'Entre 1 e 100': 'From 1 to 100',
  'Dificuldade': 'Difficulty',
  'Fácil': 'Easy',
  'Difícil': 'Hard',
  'Tipo de exercícios': 'Exercise type',
  'Escolha múltipla': 'Multiple choice',
  'Verdadeiro/Falso': 'True/False',
  'Resposta aberta': 'Open answer',
  'Escolhe a resposta correta entre várias opções.': 'Pick the right answer from several options.',
  'Indica se uma afirmação é verdadeira ou falsa.': 'Say whether a statement is true or false.',
  'Escreve a tua própria resposta ao exercício.': 'Write your own answer to the exercise.',
  'Combinação dos três tipos de exercícios.': 'A mix of the three exercise types.',
  'Matéria dos exercícios': 'Exercise material',
  'Toda a matéria selecionada.': 'All the selected material.',
  'Um assunto específico.': 'A specific topic.',
  'Assunto dos exercícios': 'Exercise topic',
  'Gerar Exercícios': 'Generate Exercises',
  'Centrado': 'Focused',
  'Indica o assunto que queres estudar.': 'Enter the topic you want to study.',
  'Os flashcards foram gerados': 'The flashcards have been generated',
  'Escolhe a matéria que queres estudar.': 'Choose the material you want to study.',
  'Tipo de estudo': 'Study type',
  'Estudo Geral': 'General Study',
  'Cria um flashcard para cada minitópico importante da matéria.': 'Creates a flashcard for each important subtopic.',
  'Estudo Centrado': 'Focused Study',
  'Cria os flashcards necessários sobre um assunto específico.': 'Creates the flashcards needed on a specific topic.',
  'Assunto dos flashcards': 'Flashcard topic',
  'Exemplo: Equações do segundo grau': 'Example: Quadratic equations',
  'Gerar Flashcards': 'Generate Flashcards',
  'Ainda não existem flashcards.': 'There are no flashcards yet.',
  'Voltar à configuração': 'Back to setup',
  'Resposta': 'Answer',
  'Pergunta': 'Question',
  'resposta': 'answer',
  'pergunta': 'question',
  'Clica no cartão para virar.': 'Click the card to flip it.',
  'Anterior': 'Previous',
  'Próximo': 'Next',
  'Sistema de login ainda não configurado.': 'Login is not set up yet.',
  'Entrar na LearnAI': 'Sign in to LearnAI',
  'Entrar': 'Sign in',
  'Ainda não tens conta?': 'Don\'t have an account yet?',
  'Explicação': 'Explanation',
  'O número máximo permitido é de 100 perguntas.': 'The maximum allowed is 100 questions.',
  'Indica o assunto do Quiz.': 'Enter the quiz topic.',
  'Introduz o tempo no formato 00:00.': 'Enter the time as 00:00.',
  'O tempo de estudo deve ser superior a zero.': 'Study time must be greater than zero.',
  'sec.': 'sec.',
  'Número de repetições:': 'Number of repetitions:',
  'Aplicar': 'Apply',
  'Reset': 'Reset',
  'Estudar': 'Study',
  'Escolhe como queres estudar a tua matéria.': 'Choose how you want to study.',
  'Documentos de estudo': 'Study documents',
  'Modo de estudo': 'Study mode',
  'Explicação detalhada da matéria.': 'Detailed explanation of the material.',
  'Resumo dos pontos principais.': 'Summary of the main points.',
  'Toda a matéria dos documentos.': 'All the material in the documents.',
  'Assunto a estudar': 'Topic to study',
  'Indica o assunto a estudar.': 'Enter the topic to study.',
  'Começar a estudar': 'Start studying',
  'Configura o questionário que queres realizar.': 'Set up the quiz you want to take.',
  'Número de perguntas': 'Number of questions',
  'Tempo máximo': 'Time limit',
  'Tempo (minutos:segundos)': 'Time (minutes:seconds)',
  'Deixa vazio para não ter limite.': 'Leave empty for no limit.',
  'Tipo de perguntas': 'Question type',
  'Perguntas por escrito': 'Written questions',
  'Escreve a tua própria resposta à pergunta.': 'Write your own answer to the question.',
  'Combinação dos três tipos de perguntas.': 'A mix of the three question types.',
  'Matéria do Quiz': 'Quiz material',
  'Assunto do Quiz': 'Quiz topic',
  'Começar Quiz': 'Start Quiz',
  'Perfil atualizado com sucesso!': 'Profile updated successfully!',
  'Adicionar documento': 'Add document',
  'Nome do ficheiro': 'File name',
  'Exemplo: Matemática.pdf': 'Example: Maths.pdf',
  'Cancelar': 'Cancel',
  'Adicionar': 'Add',
  'Já existe um ficheiro com esse nome.': 'A file with that name already exists.',
  'Biblioteca': 'Library',
  'Temporizador': 'Timer',
  'Consultar\nProgresso': 'Check\nProgress',
  'Falar com IA': 'Talk to AI',
  'Mapa Mental': 'Mind Map',
  'Adicionar ficheiro': 'Add file',
  'Mensagem...': 'Message...',
  'Enviar mensagem ao LearnAI': 'Send a message to LearnAI',
  'Seleciona os documentos que queres utilizar para estudar.': 'Select the documents you want to study with.',
  'Desmarcar todos': 'Clear all',
  'Selecionar todos': 'Select all',
  'Ainda não existem documentos.': 'There are no documents yet.',
  'Adiciona um documento para começar.': 'Add a document to get started.',
  'Remover ficheiro': 'Remove file',
  'Indica o assunto do mapa mental.': 'Enter the mind map topic.',
  'O mapa mental foi gerado': 'The mind map has been generated',
  'Configura o mapa mental que queres criar.': 'Set up the mind map you want to create.',
  'Matéria do mapa mental': 'Mind map material',
  'Assunto do mapa mental': 'Mind map topic',
  'Gerar Mapa Mental': 'Generate Mind Map',
  'Seleciona primeiro uma IA.': 'Select an AI first.',
  'Escolhe a inteligência artificial que queres utilizar.': 'Choose the AI you want to use.',
  'Não ligada': 'Not connected',
  'Conectar conta': 'Connect account',
};

// Textos com valores pelo meio. $1, $2... são as partes que mudam.
const Map<String, String> _padroes = <String, String>{
  r'^Quiz configurado: (\d+) perguntas, dificuldade (.+), tipo (.+), sem limite de tempo\.$':
      r'Quiz ready: $1 questions, difficulty $2, type $3, no time limit.',
  r'^Quiz configurado: (\d+) perguntas, dificuldade (.+), tipo (.+), tempo máximo (.+)\.$':
      r'Quiz ready: $1 questions, difficulty $2, type $3, time limit $4.',
  r'^Repetição (\d+) de (\d+)$': r'Repetition $1 of $2',
  r'^Cartão (\d+) de (\d+)$': r'Card $1 of $2',
  r'^(\d+) de (\d+) documentos selecionados$': r'$1 of $2 documents selected',
  r'^(\d+) documentos selecionados$': r'$1 documents selected',
  r'^Exercícios de dificuldade (.+)\.$': r'$1 difficulty exercises.',
  r'^Perguntas de dificuldade (.+)\.$': r'$1 difficulty questions.',
  r'^A ligação ao (.+) ainda não está configurada\.$':
      r'The connection to $1 is not set up yet.',
  r'^(.+) - (.+) selecionado\.$': r'$1 - $2 selected.',
  r'^Mensagem: (.*)$': r'Message: $1',
  r'^Nome: (.*)$': r'Name: $1',
};

// Devolve o texto no idioma escolhido.
String traduzir(String texto) {
  if (idioma.value == 'pt') return texto;

  final direto = _ingles[texto];
  if (direto != null) return direto;

  for (final padrao in _padroes.entries) {
    final partes = RegExp(padrao.key).firstMatch(texto);
    if (partes == null) continue;

    var resultado = padrao.value;
    for (var i = 1; i <= partes.groupCount; i++) {
      final parte = partes.group(i)!;
      resultado = resultado.replaceAll('\$$i', _ingles[parte] ?? parte);
    }
    return resultado;
  }

  return texto;
}

// Substitui o Text do Flutter: traduz e atualiza quando o idioma muda.
class Text extends m.StatelessWidget {
  final String data;
  final m.TextStyle? style;
  final m.TextAlign? textAlign;
  final m.TextOverflow? overflow;
  final int? maxLines;
  final bool? softWrap;

  const Text(
    this.data, {
    super.key,
    this.style,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.softWrap,
  });

  @override
  m.Widget build(m.BuildContext context) {
    return m.ValueListenableBuilder<String>(
      valueListenable: idioma,
      builder: (context, _, __) {
        return m.Text(
          traduzir(data),
          style: style,
          textAlign: textAlign,
          overflow: overflow,
          maxLines: maxLines,
          softWrap: softWrap,
        );
      },
    );
  }
}
