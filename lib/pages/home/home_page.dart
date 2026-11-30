import "package:flutter/material.dart";
import "package:projetotcc/widgets/navigation_bar.dart";

class TelaExplorar extends StatelessWidget {
  const TelaExplorar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: myBackgroundColor,
      appBar: AppBar(
        backgroundColor: myBackgroundColor,
        title: const Text("Início"),
      ),
      body: const Center(child: Text("Explorar")),
    );
  }
}
