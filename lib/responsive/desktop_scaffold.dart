import "package:flutter/material.dart";
import "package:projetotcc/pages/client_interface/home_page.dart";
import "package:projetotcc/pages/client_interface/messages_page.dart";
import "package:projetotcc/pages/client_interface/profile_page.dart";
import "package:projetotcc/widgets/lista.dart";
import "package:projetotcc/widgets/navigation_bar.dart";
import "package:projetotcc/widgets/navigation_drawer.dart";

class DesktopScaffold extends StatefulWidget {
  const DesktopScaffold({super.key});

  @override
  State<DesktopScaffold> createState() => _DesktopScaffoldState();
}

class _DesktopScaffoldState extends State<DesktopScaffold> {
  int _selectedIndex = 0;
  static const _destinationScreens = [
    TelaExplorar(),
    TelaMensagens(),
    TelaPerfil(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: myBackgroundColor,
      body: Row(
        children: [

          Container(
            width: 240,
            decoration: BoxDecoration(color: const Color(0xFF1C2B25)),

            child: myNavigationDrawer(
              currentIndex: _selectedIndex,
              onDestinationSelected: (value) {
                setState(() {
                  _selectedIndex = value;
                });
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => _destinationScreens[value],
                  ),
                );
              },
            ),
          ),

      
        ],
      ),
    );
  }
}
