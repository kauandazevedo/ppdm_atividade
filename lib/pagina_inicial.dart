import 'package:flutter/material.dart';
import 'pagina_curiosidades.dart';

class PaginaInicial extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Língua Portuguesa'),
      ),
      body: Padding( 
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),

            Text(
              'A importância da Língua Portuguesa',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade900,
              ),
            ),

            SizedBox(height: 16),

            Text(
              'A Língua Portuguesa tem origem no latim e é uma das mais faladas do mundo. '
              'Ela é essencial para comunicação, cultura e identidade de milhões de pessoas.\n\n'
              'No Brasil, ela apresenta grande diversidade de sotaques e expressões, '
              'mostrando a riqueza cultural do país.',
              style: TextStyle(height: 1.5),
            ),

            Spacer(),

            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 158, 203, 255),
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PaginaCuriosidades(),
                    ),
                  );
                },
                icon: Icon(Icons.arrow_forward),
                label: Text('Ver Curiosidades'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}