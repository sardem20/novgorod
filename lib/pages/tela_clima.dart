import 'package:flutter/material.dart';
import '../models/cidade_clima.dart';
import '../widgets/area_cidades.dart';
import '../widgets/painel_informacoes.dart';

class TelaClima extends StatelessWidget {
  TelaClima({super.key});


  final List<CidadeClima> todasAsCidades = [
    CidadeClima(nome: 'Belo Horizonte', temperatura: '28°C', condicao: 'Ensolarado', icone: Icons.wb_sunny),
    CidadeClima(nome: 'Curitiba', temperatura: '17°C', condicao: 'Chuvoso', icone: Icons.umbrella),
    CidadeClima(nome: 'São Paulo', temperatura: '22°C', condicao: 'Nublado', icone: Icons.cloud),
    CidadeClima(nome: 'Rio de Janeiro', temperatura: '32°C', condicao: 'Quente', icone: Icons.local_fire_department),
    CidadeClima(nome: 'Porto Alegre', temperatura: '15°C', condicao: 'Frio', icone: Icons.ac_unit),
    CidadeClima(nome: 'Natal', temperatura: '29°C', condicao: 'Vento Forte', icone: Icons.air),
    CidadeClima(nome: 'Salvador', temperatura: '30°C', condicao: 'Ensolarado', icone: Icons.wb_sunny),
    CidadeClima(nome: 'Manaus', temperatura: '27°C', condicao: 'Tempestade', icone: Icons.thunderstorm),
    CidadeClima(nome: 'Brasília', temperatura: '24°C', condicao: 'Nublado', icone: Icons.cloud),
    CidadeClima(nome: 'Florianópolis', temperatura: '19°C', condicao: 'Chuvoso', icone: Icons.umbrella),
  ];

  @override
  Widget build(BuildContext context) {
    
    double larguraTela = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima Agora'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      
      body: LayoutBuilder(
        builder: (context, constraints) {
          
          
          String dispositivo = 'Celular';
          int colunasGride = 1;
          
         
          List<CidadeClima> cidadesFiltradas = todasAsCidades.sublist(0, 4); 

          
          if (constraints.maxWidth >= 900) {
            dispositivo = 'Desktop';
            colunasGride = 3;
            cidadesFiltradas = todasAsCidades; 
          } 
         
          else if (constraints.maxWidth >= 600) {
            dispositivo = 'Tablet';
            colunasGride = 2;
            cidadesFiltradas = todasAsCidades; 
          }

         
          return SingleChildScrollView(
            child: Column(
              children: [
                
                
                AspectRatio(
                  aspectRatio: 16 / 4, 
                  child: Container(
                    color: Colors.blue.shade700,
                    padding: const EdgeInsets.all(16),
                    alignment: Alignment.center,
                    child: const FittedBox(
                      fit: BoxFit.scaleDown, 
                      child: Column(
                        children: [
                          Text(
                            '☀️ Clima Agora',
                            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          Text(
                            'Confira as condições do tempo em diversas cidades.',
                            style: TextStyle(fontSize: 18, color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

               
                Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.grey.shade200,
                  width: double.infinity,
                  child: Text(
                    'Largura atual: ${larguraTela.toStringAsFixed(0)} px | Dispositivo: $dispositivo',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),

              
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Wrap(
                    spacing: 8.0, 
                    runSpacing: 4.0, 
                    children: const [
                      Chip(label: Text('Ensolarado')),
                      Chip(label: Text('Chuvoso')),
                      Chip(label: Text('Frio')),
                      Chip(label: Text('Quente')),
                      Chip(label: Text('Nublado')),
                      Chip(label: Text('Vento Forte')),
                      Chip(label: Text('Tempestade')), 
                    ],
                  ),
                ),

                
                if (dispositivo == 'Desktop')
                  
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3, 
                        child: AreaCidades(cidades: cidadesFiltradas, colunas: colunasGride),
                      ),
                      Expanded(
                        flex: 1, 
                        child: PainelInformacoes(tipoDispositivo: dispositivo),
                      ),
                    ],
                  )
                else
                  
                  Column(
                    children: [
                      AreaCidades(cidades: cidadesFiltradas, colunas: colunasGride),
                      PainelInformacoes(tipoDispositivo: dispositivo),
                    ],
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}