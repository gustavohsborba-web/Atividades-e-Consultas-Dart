import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorSchemeSeed: Colors.teal,
      useMaterial3: true,
      scaffoldBackgroundColor: Color(0xFFF2F9F8),
    ),
    home: TelaInicial(),
  ));
}

class TelaInicial extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Iron Force Gym'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== LISTA DE MONTAGEM =====
              cabecalho(),
              cartaoPlano(),
              linhaEstrutura(),
              botaoDetalhes(context),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== BLOCOS DA TELA =====

Widget cabecalho() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Treine sem limites', style: TextStyle(fontSize: 28)),
      Text('Musculação, boxe e funcional no mesmo lugar.'),
      SizedBox(height: 12),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [
            Icon(Icons.star, color: Colors.amber),
            SizedBox(width: 4),
            Text('4,9'),
          ]),
          Row(children: [
            Icon(Icons.access_time, color: Colors.teal),
            SizedBox(width: 4),
            Text('05h30 às 22h30'),
          ]),
        ],
      ),
      SizedBox(height: 24),
    ],
  );
}

Widget cartaoPlano() {
  return Card(
    color: Colors.white,
    elevation: 2,
    child: Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(Icons.fitness_center, size: 100, color: Colors.teal),
          SizedBox(height: 16),
          Text('Plano Mensal Completo', style: TextStyle(fontSize: 24)),
          SizedBox(height: 8),
          Text('Acesso livre à musculação e aulas de boxe.'),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('R\$ 99,90', style: TextStyle(fontSize: 24)),
              Row(children: [
                Icon(Icons.local_fire_department, color: Colors.teal),
                SizedBox(width: 4),
                Text('Mais escolhido'),
              ]),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget linhaEstrutura() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(height: 24),
      Text('Diferenciais da unidade', style: TextStyle(fontSize: 20)),
      SizedBox(height: 12),
      Row(children: [
        Expanded(child: cartaoInfo(Icons.sports_mma, 'Ringue', 'Sparring oficial')),
        SizedBox(width: 12),
        Expanded(child: cartaoInfo(Icons.assignment_turned_in, 'Avaliação', 'Incluída')),
      ]),
    ],
  );
}

Widget cartaoInfo(IconData icone, String titulo, String info) {
  return Card(
    color: Colors.teal[100],
    elevation: 0,
    child: Padding(
      padding: EdgeInsets.all(16),
      child: Column(children: [
        Icon(icone, size: 30, color: Colors.teal),
        SizedBox(height: 8),
        Text(titulo, textAlign: TextAlign.center),
        SizedBox(height: 4),
        Text(info, textAlign: TextAlign.center),
      ]),
    ),
  );
}

Widget botaoDetalhes(BuildContext context) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SizedBox(height: 24),
      ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => TelaDetalhesPlano()),
          );
        },
        child: Text('Ver detalhes do plano'),
      ),
    ],
  );
}

class TelaDetalhesPlano extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalhes do Plano'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(Icons.fitness_center, size: 130, color: Colors.teal),
              SizedBox(height: 24),
              Text(
                'Plano Mensal Completo',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28),
              ),
              SizedBox(height: 20),
              Card(
                color: Colors.white,
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('O que está incluso?', style: TextStyle(fontSize: 20)),
                      SizedBox(height: 12),
                      Text('Acesso ilimitado a todos os aparelhos, ficha de treino personalizada, '
                          'avaliação física mensal e treinos coletivos de boxe sem taxa de matrícula.'),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              Text(
                'R\$ 99,90',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 30),
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Voltar ao início'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
