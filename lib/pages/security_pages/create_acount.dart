import "package:flutter/material.dart";
import "package:projetotcc/widgets/navigation_bar.dart";

class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: myBackgroundColor,
      appBar: AppBar(
        backgroundColor: myBackgroundColor,
        title: const Text("Create Account"),
      ),
      body: const Center(child: Text("Create Account")),
    );
  }
}
