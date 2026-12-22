import "package:flutter/material.dart";
import "package:projetotcc/widgets/navigation_bar.dart";

class Tela_Portofolio extends StatelessWidget {
  const Tela_Portofolio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: myBackgroundColor,
      appBar: AppBar(
        backgroundColor: myBackgroundColor,
        title: const Text("Portfólio"),
      ),
      body: const Center(child: Text("Portfólio")),
    );
  }
}
