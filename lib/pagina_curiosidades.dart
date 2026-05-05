import 'package:flutter/material.dart';

class PaginaCuriosidades extends StatelessWidget {
  final List<String> curiosidades = [
    'É a 6ª língua mais falada do mundo',
    'Possui mais de 250 milhões de falantes',
    'É idioma oficial em 9 países',
    'A palavra "saudade" é única e difícil de traduzir',
    'O português tem origem no latim vulgar',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Curiosidades'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Curiosidades da Língua Portuguesa',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade900,
              ),
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: curiosidades.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 3,
                    margin: EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: Icon(Icons.star, color: const Color.fromARGB(255, 0, 106, 255)),
                      title: Text(curiosidades[index]),
                    ),
                  );
                },
              ),
            ),

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 150, 185, 224),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back),
              label: Text('Voltar'),
            )
          ],
        ),
      ),
    );
  }
}