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
            child: Text('Tela Explorar'),
         ),
            //TELA MENSAGENS Cliente
            TextButton(
             onPressed: () {
               Navigator.pushNamed(context, '/messages');
             },
             child: Text('Tela Mensagens'),
           ),
            //TELA PERFIL Cliente
             
            TextButton(
              onPressed: () {
               Navigator.pushNamed(context, '/perfil');
             },
             child: Text('Tela Perfil'),
              ),
      
     //Prestador Interface
            //portofolio
            TextButton(
                    onPressed: () 
              {
                Navigator.pushNamed(context, '/portofolio');
              },
            child: Text('Tela portofolio'),
              ),

             //Tela Configurações               
             TextButton(
               onPressed: () 
              {
                Navigator.pushNamed(context, '/settings');
              },
              child: Text('Tela Configurações'),
         ),

             //Tela Dashboard
             TextButton(
               onPressed: () 
              {
                Navigator.pushNamed(context, '/dashboard');
              },
            child: Text('Tela Dashboard'),
              ),
             
             //Tela Publicar
             TextButton(
               onPressed: () 
              {
                Navigator.pushNamed(context, '/publicar');
              },
            child: Text('Tela Publicar'),
              ),           
                           
              //Tela Mensagens Prestador
              TextButton(
               onPressed: () 
              {
                Navigator.pushNamed(context, '/mensagens prestador');
              },
            child: Text('Tela Mensagens Prestador'),
              ),       
             
             //Telas de Login
              TextButton(onPressed:()
              {
                Navigator.pushNamed(context, '/login');
              }, child: Text('Tela Login')),
              
              //Tela Create Account
              TextButton(onPressed:()
              {
                Navigator.pushNamed(context, '/create_account');
              }, 
              child: Text('Tela Criar Conta')
              ),
              
               ],
            )
        ),
      );

  
}