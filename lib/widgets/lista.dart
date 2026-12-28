import "package:flutter/material.dart";

Widget pages (BuildContext context){
  return 
      Center(
        child: Container(
          width: 300,
          height: 500,
          decoration: BoxDecoration(
            color: const Color(0xFF1C2B25),
            borderRadius: BorderRadius.circular(10),
            boxShadow:[
              BoxShadow(
                blurRadius: 10,
               color: Colors.black.withValues(alpha: 0.5)
               )
            ]
          ),
          child: Column(
            children: [
              //TELA EXPLORAR Cliente
               TextButton(
               onPressed: () 
              {
                Navigator.pushNamed(context, '/home');
              },
            child: Text('Tela Explorar - Guilherme'),
         ),
            //TELA MENSAGENS Cliente
            TextButton(
             onPressed: () {
               Navigator.pushNamed(context, '/messages');
             },
             child: Text('Tela Mensagens - Jorge'),
           ),
            //TELA PERFIL Cliente
             
            TextButton(
              onPressed: () {
               Navigator.pushNamed(context, '/perfil');
             },
             child: Text('Tela Perfil - Guilherme'),
              ),
      
     //Prestador Interface
            //portofolio
            TextButton(
                    onPressed: () 
              {
                Navigator.pushNamed(context, '/portofolio');
              },
            child: Text('Tela portofolio - Kelvin'),
              ),

             //Tela Configurações               
             TextButton(
               onPressed: () 
              {
                Navigator.pushNamed(context, '/settings');
              },
              child: Text('Tela Configurações - Erwin'),
         ),

             //Tela Dashboard
             TextButton(
               onPressed: () 
              {
                Navigator.pushNamed(context, '/dashboard');
              },
            child: Text('Tela Dashboard - Kelvin'),
              ),
             
             //Tela Publicar
             TextButton(
               onPressed: () 
              {
                Navigator.pushNamed(context, '/publicar');
              },
            child: Text('Tela Publicar - Ivan'),
              ),           
                           
              //Tela Mensagens Prestador
              TextButton(
               onPressed: () 
              {
                Navigator.pushNamed(context, '/mensagens prestador');
              },
            child: Text('Tela Mensagens Prestador - Jorge'),
              ),       
             
             //Telas de Login
              TextButton(onPressed:()
              {
                Navigator.pushNamed(context, '/login');
              }, child: Text('Tela Login - Ivan')),
              
              //Tela Create Account
              TextButton(onPressed:()
              {
                Navigator.pushNamed(context, '/create_account');
              }, 
              child: Text('Tela Criar Conta - Ivan')
              ),
              
               ],
            )
        ),
      );

  
}