import "package:flutter/material.dart";
import "package:projetotcc/widgets/navigation_bar.dart";

class Tela_Publicar extends StatelessWidget {
  const Tela_Publicar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: myBackgroundColor,
      appBar: AppBar(
        backgroundColor: myBackgroundColor,
        title: const Text("Publicar Serviço"),
      ),
      body: const Center(child: Text("Publicar Serviço")),
    );
  }
}
