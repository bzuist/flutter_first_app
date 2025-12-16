import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("О приложении")),
      body: const Center(
        child: Text(
          "Приложение 'Заметки'\n"
          "Сделано на Flutter\n"
          "Работает на Android, Windows и Авроре",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
