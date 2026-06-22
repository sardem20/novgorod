import 'package:flutter/material.dart';

class PainelInformacoes extends StatelessWidget {
  
  final String tipoDispositivo;

  const PainelInformacoes({super.key, required this.tipoDispositivo});

  @override
  Widget build(BuildContext context) {
    
    return Card(
      color: Colors.blue.shade50, 
      elevation: 3,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            
            const Text(
              'Informações Extras',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Divider(), 

            const Text('💧 Umidade: 65%', style: TextStyle(fontSize: 16, height: 1.5)),
            const Text('💨 Vento: 12 km/h', style: TextStyle(fontSize: 16, height: 1.5)),
            const Text('🌡️ Sensação térmica: 30°C', style: TextStyle(fontSize: 16, height: 1.5)),
            const Text('🌅 Nascer do sol: 06:10', style: TextStyle(fontSize: 16, height: 1.5)),
            
            
            if (tipoDispositivo == 'Desktop') ...[
              const SizedBox(height: 15),
              const Row(
                children: [
                  Icon(Icons.public, color: Colors.green),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '🌎 Dados climáticos atualizados em tempo real.',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                  ),
                ],
              ),
            ],

            
            if (tipoDispositivo == 'Tablet') ...[
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity, 
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.calendar_month),
                  label: const Text('Ver previsão para 7 dias'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}