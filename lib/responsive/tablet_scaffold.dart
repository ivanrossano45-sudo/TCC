import "package:flutter/material.dart";
import "package:flutter_svg/flutter_svg.dart";
import "package:google_fonts/google_fonts.dart";
import "package:projetotcc/responsive/navigation_bar.dart";

class TabletScaffold extends StatefulWidget {
  const TabletScaffold({super.key});

  @override
  State<TabletScaffold> createState() => _TabletScaffoldState();
}

class _TabletScaffoldState extends State<TabletScaffold> {
  int _selectedIndex = 0;

  static const _destinationNames = ["Início", "Mensagens", "Perfil"];

  Text _destinationLabel(String label, int index) {
    final selected = _selectedIndex == index;
    return Text(
      label,
      style: GoogleFonts.nunitoSans(
        fontSize: 11,
        fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
        color: selected ? const Color(0xFF9BE0B5) : const Color(0xFFBDC9C1),
      ),
    );
  }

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
      drawer: Drawer(
        width: 240,
        backgroundColor: const Color(0xFF1C2B25),
        child: NavigationDrawer(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (value) {
            setState(() {
              _selectedIndex = value;
            });
            Navigator.of(context).pop();
          },
          backgroundColor: const Color(0xFF1C2B25),
          surfaceTintColor: Colors.transparent,
          elevation: 2,
          indicatorColor: const Color(0xFF304D3D),
          indicatorShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 20, 12, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        "assets/icons/kusula_logo.svg",
                        width: 36,
                        height: 36,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "Kúsula",
                        style: GoogleFonts.nunitoSans(
                          fontSize: 40,
                          fontWeight: FontWeight.w900,
                          color: const Color(0xFFF6F8F6),
                        ),
                      ),
                  
                    ],
                  ),
                
                       Text(
                          "Encontre o seu serviço",
                          style: GoogleFonts.nunitoSans(
                            fontSize: 10,
                            fontStyle: FontStyle.normal,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFFBDC9C1),
                          ),
                          ),
              ],
                ),
            
            ),
            NavigationDrawerDestination(
              icon: SvgPicture.asset(
                "assets/icons/home_icon.svg",
                width: 23,
                height: 23,
                colorFilter: const ColorFilter.mode(
                  Color(0xFFBDC9C1),
                  BlendMode.srcIn,
                ),
              ),
              label: _destinationLabel("Início", 0),
              selectedIcon: SvgPicture.asset(
                "assets/icons/filled_home_icon.svg",
                width: 24,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF9BE0B5),
                  BlendMode.srcIn,
                ),
              ),
            ),
            NavigationDrawerDestination(
              icon: SvgPicture.asset(
                "assets/icons/message_icon.svg",
                width: 23,
                height: 23,
                colorFilter: const ColorFilter.mode(
                  Color(0xFFBDC9C1),
                  BlendMode.srcIn,
                ),
              ),
              label: _destinationLabel("Mensagens", 1),
              selectedIcon: SvgPicture.asset(
                "assets/icons/filled_message_icon.svg",
                width: 24,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF9BE0B5),
                  BlendMode.srcIn,
                ),
              ),
            ),
            NavigationDrawerDestination(
              icon: SvgPicture.asset(
                "assets/icons/profile_icon.svg",
                width: 23,
                height: 23,
                colorFilter: const ColorFilter.mode(
                  Color(0xFFBDC9C1),
                  BlendMode.srcIn,
                ),
              ),
              label: _destinationLabel("Perfil", 2),
              selectedIcon: SvgPicture.asset(
                "assets/icons/profile_icon.svg",
                width: 24,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF9BE0B5),
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      ),
      body: const SizedBox.expand(),
    );
  }
}
