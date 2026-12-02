import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorSchemeSeed: Colors.deepOrange,
      useMaterial3: true,
      scaffoldBackgroundColor: Color(0xFFFFF8F2),
    ),
    home: TelaInicial(),
  ));
}

class TelaInicial extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Lanche Express'),
        backgroundColor: Colors.deepOrange,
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
              cartaoProduto(),
              linhaInfo(),
              horario(),
              maisPedidos(),
              botaoDetalhes(context),
              botaoSobre(context), // Exercício 4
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
      Text('Bateu a fome?', style: TextStyle(fontSize: 28)),
      Text('Seu próximo lanche está aqui.'),
      SizedBox(height: 12),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(children: [
            Icon(Icons.star, color: Colors.amber),
            SizedBox(width: 4),
            Text('4,8'),
          ]),
          Row(children: [
            Icon(Icons.delivery_dining, color: Colors.deepOrange),
            SizedBox(width: 4),
            Text('Entrega em 30 min'),
          ]),
        ],
      ),
      SizedBox(height: 24),
    ],
  );
}

Widget cartaoProduto() {
  return Card(
    color: Colors.white,
    elevation: 2,
    child: Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(Icons.lunch_dining, size: 100, color: Colors.deepOrange),
          SizedBox(height: 16),
          Text('X-Burguer Especial', style: TextStyle(fontSize: 24)),
          SizedBox(height: 8),
          Text('Pão macio, hambúrguer e cheddar.'),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('R\$ 32,90', style: TextStyle(fontSize: 24)),
              Row(children: [
                Icon(Icons.local_fire_department, color: Colors.deepOrange),
                SizedBox(width: 4),
                Text('Mais pedido'),
              ]),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget linhaInfo() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(height: 24),
      Text('Feito para o seu momento', style: TextStyle(fontSize: 20)),
      SizedBox(height: 12),
      Row(children: [
        Expanded(child: cartaoInfo(Icons.timer_outlined, 'Preparo', '25 min')),
        SizedBox(width: 12),
        Expanded(child: cartaoInfo(Icons.restaurant, 'Porção', '1 pessoa')),
        SizedBox(width: 12),
        Expanded(child: cartaoInfo(Icons.bolt, 'Calorias', '540 kcal')),
      ]),
    ],
  );
}

Widget cartaoInfo(IconData icone, String titulo, String info) {
  return Card(
    color: Colors.orange[100],
    elevation: 0,
    child: Padding(
      padding: EdgeInsets.all(16),
      child: Column(children: [
        Icon(icone, size: 30, color: Colors.deepOrange),
        SizedBox(height: 8),
        Text(titulo, textAlign: TextAlign.center),
        SizedBox(height: 4),
        Text(info, textAlign: TextAlign.center),
      ]),
    ),
  );
}

Widget horario() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SizedBox(height: 24),
      Card(
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.access_time, color: Colors.deepOrange),
                  SizedBox(width: 8),
                  Text('Horário de funcionamento', style: TextStyle(fontSize: 20)),
                ],
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Segunda a sexta'),
                  Text('18h às 23h'),
                ],
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Sábado e domingo'),
                  Text('18h às 00h'),
                ],
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

Widget cartaoItem(IconData icone, String nome, String preco) {
  return Card(
    color: Colors.white,
    child: Padding(
      padding: EdgeInsets.all(12),
      child: Row(children: [
        Icon(icone, color: Colors.deepOrange),
        SizedBox(width: 12),
        Expanded(child: Text(nome)),
        Text(preco),
      ]),
    ),
  );
}

Widget maisPedidos() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(height: 24),
      Text('Outros itens', style: TextStyle(fontSize: 20)),
      SizedBox(height: 12),
      cartaoItem(Icons.local_drink, 'Refrigerante lata', 'R\$ 6,00'),
      cartaoItem(Icons.fastfood, 'Batata frita média', 'R\$ 14,50'),
      cartaoItem(Icons.icecream, 'Milk-shake chocolate', 'R\$ 18,00'),
    ],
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
            MaterialPageRoute(builder: (context) => TelaDetalhes()),
          );
        },
        child: Text('Conhecer o lanche'),
      ),
    ],
  );
}

// EXERCÍCIO 4: Botão e Tela Sobre
Widget botaoSobre(BuildContext context) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SizedBox(height: 12),
      ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => TelaSobre()),
          );
        },
        child: Text('Sobre a loja'),
      ),
    ],
  );
}

class TelaDetalhes extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nosso especial'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(Icons.lunch_dining, size: 130, color: Colors.deepOrange),
              SizedBox(height: 24),
              Text(
                'X-Burguer Especial',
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
                      Text('O que vem no lanche?', style: TextStyle(fontSize: 20)),
                      SizedBox(height: 12),
                      Text('Pão brioche, hambúrguer de 150 g, cheddar, alface e molho especial.'),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              Text(
                'R\$ 32,90',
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

class TelaSobre extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sobre a loja'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(Icons.storefront, size: 120, color: Colors.deepOrange),
              SizedBox(height: 16),
              Text(
                'Lanche Express',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28),
              ),
              SizedBox(height: 24),
              Card(
                color: Colors.white,
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.location_on, color: Colors.deepOrange),
                          SizedBox(width: 12),
                          Expanded(child: Text('Av. Getúlio Vargas, 450 - Centro, Fraiburgo - SC')),
                        ],
                      ),
                      SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(Icons.phone, color: Colors.deepOrange),
                          SizedBox(width: 12),
                          Text('(49) 99999-1234'),
                        ],
                      ),
                    ],
                  ),
                ),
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
