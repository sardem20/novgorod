import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'pages/tela_clima.dart'; 

void main() {
  runApp(const MeuAplicativoClima()); 
}

class MeuAplicativoClima extends StatelessWidget {
  const MeuAplicativoClima({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clima Agora',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true, 
      ),
      home: TelaClima(), 
    );
  }
}