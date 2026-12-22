import "package:flutter/material.dart";
import "package:projetotcc/widgets/navigation_bar.dart";

class TelaMensagens extends StatelessWidget {
  const TelaMensagens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: myBackgroundColor,
      appBar: AppBar(
        backgroundColor: myBackgroundColor,
        title: const Text("Mensagens"),
      ),
      body: const Center(child: Text("Mensagens")),
    );
  }
}
