import "package:flutter/material.dart";
import "package:projetotcc/widgets/navigation_bar.dart";

class TelaPerfil extends StatelessWidget {
  const TelaPerfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: myBackgroundColor,
      appBar: AppBar(
        backgroundColor: myBackgroundColor,
        title: const Text("Perfil"),
      ),
      body: const Center(child: Text("Perfil")),
    );
  }
}
