import 'package:flutter/material.dart' hide Text;

import 'texto.dart';

class EditarPerfilPage extends StatefulWidget {
  final String nomeAtual;

  const EditarPerfilPage({
    super.key,
    required this.nomeAtual,
  });

  @override
  State<EditarPerfilPage> createState() => _EditarPerfilPageState();
}

class _EditarPerfilPageState extends State<EditarPerfilPage> {
  late final TextEditingController nomeController;

  @override
  void initState() {
    super.initState();
    nomeController = TextEditingController(text: widget.nomeAtual);
  }

  @override
  void dispose() {
    nomeController.dispose();
    super.dispose();
  }

  void guardarPerfil() {
    final nome = nomeController.text.trim();

    if (nome.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Introduz um nome válido.'),
        ),
      );
      return;
    }

    Navigator.pop(context, nome);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 235, 235, 235),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 200, 209, 217),
        foregroundColor: Colors.black,
        title: const Text('Editar Perfil'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 200, 209, 217),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 45,
                    backgroundColor: Color.fromARGB(255, 180, 180, 180),
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Editar Perfil',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),
                  TextField(
                    controller: nomeController,
                    maxLength: 40,
                    decoration: InputDecoration(
                      labelText: traduzir('Nome de utilizador'),
                      prefixIcon: Icon(Icons.person_outline),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color.fromARGB(255, 166, 166, 166),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: guardarPerfil,
                      child: const Text('Guardar alterações'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}