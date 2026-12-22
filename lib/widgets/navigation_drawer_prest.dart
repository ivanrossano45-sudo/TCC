import "package:flutter/material.dart";
import "package:flutter_svg/flutter_svg.dart";
import "package:google_fonts/google_fonts.dart";

Widget myNavigationDrawerPrestador({
  required int currentIndex,
  required ValueChanged<int> onDestinationSelected,
}) {
  Text destinationLabel(String label, int index) {
    final selected = currentIndex == index;
    return Text(
      label,
      style: GoogleFonts.nunitoSans(
        fontSize: 11,
        fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
        color: selected ? const Color(0xFF9BE0B5) : const Color(0xFFBDC9C1),
      ),
    );
  }

  Widget destinationIcon(String asset, int index) {
    final selected = currentIndex == index;
    return SvgPicture.asset(
      asset,
      width: 23,
      height: 23,
      colorFilter: ColorFilter.mode(
        selected ? const Color(0xFF9BE0B5) : const Color(0xFFBDC9C1),
        BlendMode.srcIn,
      ),
    );
  }

  return NavigationDrawer(
    selectedIndex: currentIndex,
    onDestinationSelected: onDestinationSelected,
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
        icon: destinationIcon("assets/icons/dashboard_icon.svg", 0),
        label: destinationLabel("Dashboard", 0),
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
        icon: destinationIcon("assets/icons/images_icon.svg", 1),
        label: destinationLabel("Portfólio", 1),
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
        icon: destinationIcon("assets/icons/message_icon.svg", 2),
        label: destinationLabel("Mensagens", 2),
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
        icon:destinationIcon("assets/icons/plus_icon.svg", 3) ,
       label: destinationLabel("Publicar", 3),
       selectedIcon: SvgPicture.asset(
        "assets/icons/filled_message_icon.svg",
        width: 24,
        colorFilter: const ColorFilter.mode(
        Color(0xFF9BE0B5),
        BlendMode.srcIn,
       ),
      ),
    ),
    ],
  );
}
