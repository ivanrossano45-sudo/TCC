import "package:flutter/material.dart";
import "package:projetotcc/widgets/navigation_bar.dart";

class Tela_Mensagens_Prest extends StatelessWidget {
  const Tela_Mensagens_Prest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: myBackgroundColor,
      appBar: AppBar(
        backgroundColor: myBackgroundColor,
        title: const Text("Mensagens Prestador"),
      ),
      body: const Center(child: Text("Mensagens Prestador")),
    );
  }
}
