import "package:flutter/material.dart";
import "package:google_fonts/google_fonts.dart";
import "package:projetotcc/widgets/navigation_bar.dart";

import "../widgets/lista.dart" show pages;

class MobileScaffold extends StatefulWidget {
  const MobileScaffold({super.key});

  @override
  State<MobileScaffold> createState() => _MobileScaffoldState();
}

class _MobileScaffoldState extends State<MobileScaffold> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        toolbarHeight: 36,
        backgroundColor: myBackgroundColor,
        title: Text(
          "Kusula",
          style: GoogleFonts.nunitoSans(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF9BE0B5),
          ),
         ),
        ),
      backgroundColor:  Color(0xFF23372F),
      body: Column(
        children: [
          pages(context),
        ],
      ),
      
      bottomNavigationBar: myNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}