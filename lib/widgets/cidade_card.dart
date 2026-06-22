import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';

class CidadeCard extends StatelessWidget {
  
  final CidadeClima cidade;

  const CidadeCard({super.key, required this.cidade});

  @override
  Widget build(BuildContext context) {
    
    return Card(
      elevation: 4, 
      margin: const EdgeInsets.all(8), 
      child: Padding(
        padding: const EdgeInsets.all(12.0), 

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, 
          children: [
            
            Icon(cidade.icone, size: 40, color: Colors.blue),
            const SizedBox(height: 8), 

            Text(
              cidade.nome,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            
            
            Text(
              cidade.temperatura,
              style: const TextStyle(fontSize: 22, color: Colors.orange, fontWeight: FontWeight.bold),
            ),
            
            
            Text(
              cidade.condicao,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 8),
            
            
            ElevatedButton(
              onPressed: () {
                
              },
              child: const Text('Ver detalhes'),
            ),
          ],
        ),
      ),
    );
  }
}