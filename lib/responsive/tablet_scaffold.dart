import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:projetotcc/pages/client_interface/home_page.dart";
import "package:projetotcc/pages/client_interface/messages_page.dart";
import "package:projetotcc/pages/client_interface/profile_page.dart";
import "package:projetotcc/widgets/lista.dart";
import "package:projetotcc/widgets/navigation_bar.dart";
import "package:projetotcc/widgets/navigation_drawer.dart";

class TabletScaffold extends StatefulWidget {
  const TabletScaffold({super.key});

  @override
  State<TabletScaffold> createState() => _TabletScaffoldState();
}

class _TabletScaffoldState extends State<TabletScaffold> {
  int _selectedIndex = 0;

  static const _destinationNames = ["Início", "Mensagens", "Perfil"];
  static const _destinationScreens = [
    TelaExplorar(),
    TelaMensagens(),
    TelaPerfil(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: myBackgroundColor,
      appBar: AppBar(
        backgroundColor: myBackgroundColor,
        surfaceTintColor: Colors.transparent,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            color: const Color(0xFFBDC9C1),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Text(
          _destinationNames[_selectedIndex],
          style: GoogleFonts.nunitoSans(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF9BE0B5),
          ),
        ),
      ),
      body:Column(
        children: [
          pages(context),
        ],
      ) ,
      drawer: Drawer(
        width: 240,
        backgroundColor: const Color(0xFF1C2B25),
        child: myNavigationDrawer(
          currentIndex: _selectedIndex,
          onDestinationSelected: (value) {
            setState(() {
              _selectedIndex = value;
            });
            Navigator.of(context).pop();
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => _destinationScreens[value],
              ),
            );
          },
        ),
      ),
    );
  }
}
