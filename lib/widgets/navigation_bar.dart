import "package:flutter/material.dart";
import "package:flutter_svg/svg.dart";
import "package:google_fonts/google_fonts.dart" as google_fonts;

var myBackgroundColor = const Color(0xFF23372F);

Widget myNavigationBar({
  required int currentIndex,
  required ValueChanged<int> onTap,
}) {
  Widget navigationIcon(String asset, int index) {
    return SvgPicture.asset(
      asset,
      width: 23,
      height: 23,
      colorFilter: ColorFilter.mode(
        currentIndex == index
            ? const Color(0xFF9BE0B5)
            : const Color(0xFFBDC9C1),
        BlendMode.srcIn,
      ),
    );
  }

  return Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BottomNavigationBar(
        backgroundColor: const Color(0xFF1C2B25),
            elevation: 10,
            selectedItemColor: const Color(0xFF9BE0B5),
            unselectedItemColor: const Color(0xFFBDC9C1),

            selectedIconTheme: IconThemeData(
              color: const Color(0xFF9BE0B5),
            ),

            unselectedIconTheme: IconThemeData(
              color: const Color(0xFFBDC9C1),
            ),
            currentIndex: currentIndex,
            onTap: onTap,

            selectedLabelStyle: google_fonts.GoogleFonts.nunitoSans(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF9BE0B5),
            ),
            unselectedLabelStyle: google_fonts.GoogleFonts.nunitoSans(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: const Color(0xFFBDC9C1),
            ),
            items:  <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: navigationIcon("assets/icons/home_icon.svg", 0),
                label: 'Início',
                
              ),

              BottomNavigationBarItem(
                icon: navigationIcon("assets/icons/message_icon.svg", 1),
                label: 'Mensagens',
              ),

              BottomNavigationBarItem(
                icon: navigationIcon("assets/icons/profile_icon.svg", 2),
                label: 'Perfil',
              ),
            ],
          ),
        ),
      );
}

