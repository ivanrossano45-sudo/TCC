import "package:flutter/material.dart";
import "package:projetotcc/widgets/navigation_bar.dart";

class Tela_Settings extends StatelessWidget {
  const Tela_Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: myBackgroundColor,
      appBar: AppBar(
        backgroundColor: myBackgroundColor,
        title: const Text("Configurações"),
      ),
      body: const Center(child: Text("Configurações")),
    );
  }
}
