import "package:flutter/material.dart";
import "package:projetotcc/widgets/navigation_bar.dart";

class Tela_Dashboard extends StatelessWidget {
  const Tela_Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: myBackgroundColor,
      appBar: AppBar(
        backgroundColor: myBackgroundColor,
        title: const Text("Dashboard"),
      ),
      body: const Center(child: Text("Dashboard")),
    );
  }
}
