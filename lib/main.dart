import 'package:flutter/material.dart';
import 'package:projetotcc/pages/client_interface/home_page.dart';
import 'package:projetotcc/pages/client_interface/messages_page.dart';
import 'package:projetotcc/pages/client_interface/profile_page.dart';
import 'package:projetotcc/pages/provider_interface/dashboard.dart';
import 'package:projetotcc/pages/provider_interface/mensagens.dart';
import 'package:projetotcc/pages/provider_interface/portofolio.dart';
import 'package:projetotcc/pages/provider_interface/publicar.dart';
import 'package:projetotcc/pages/provider_interface/settings.dart';
import 'package:projetotcc/pages/security_pages/login_screen.dart';
import 'package:projetotcc/pages/security_pages/create_acount.dart';
import 'responsive/responsiveui.dart';
import 'responsive/mobile_scaffold.dart';
import 'responsive/tablet_scaffold.dart';
import 'responsive/desktop_scaffold.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of the application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
       //Interface do cliente
       "/home":(context)=> TelaExplorar(),
       "/messages":(context)=> TelaMensagens(),
       "/perfil":(context)=> TelaPerfil(),
       //Interface do prestador
        "/portofolio":(context) => Tela_Portofolio(),
        "/settings":(context)=> Tela_Settings(),
        "/dashboard":(context)=> Tela_Dashboard(),
        "/publicar":(context)=> Tela_Publicar(),
         "/mensagens prestador":(context)=> Tela_Mensagens_Prest(),
        //Telas de criação de conta
        "/login":(context)=> LoginScreen(),
        "/create_account":(context)=> CreateAccountScreen(),
        },
      debugShowCheckedModeBanner: false,
      home: ResponsiveUi(
        mobileScaffold: const MobileScaffold(),
        tabletScaffold: const TabletScaffold(),
        desktopScaffold: const DesktopScaffold(),
      ),
    );
  }
}


