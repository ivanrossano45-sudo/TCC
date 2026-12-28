import "package:flutter/material.dart";

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
  decoration: BoxDecoration(
    image: DecorationImage(
      image:AssetImage('assets/images/shaking_hands.png'),
      fit: BoxFit.cover,
    ),
  ),
  child: Scaffold(
    backgroundColor: Colors.transparent,
    body:Column(
      children: [Container(

        width: 518,
        height: 638,
        decoration:BoxDecoration(
          color: Color(0xFF182A21).withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(30),
        ),
      )],
    ),

  ),
);
  }
}
