import 'package:flutter/material.dart';
import 'screens/pagina1.dart';
import 'screens/pagina2.dart';
import 'screens/pagina3.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Cuerpo());
  }
}

class Cuerpo extends StatelessWidget {
  Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            Text('Drawer'),
            TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text('Información'),
                    content: Text(
                      'Ejercicios de Programacion\n'
                      'Programador: Alex Lumbi\n'
                      'Carrera: Desarrollo de Software',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text('Cerrar'),
                      ),
                    ],
                  ),
                );
              },
              child: Text('Ver Información'),
            ),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: Text('Pagina 1'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => Pagina1())
                );
              },
            ),
            ListTile(
              title: Text('Pagina 2'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => Pagina2())
                );
              },
            ),
            ListTile(
              title: Text('Pagina 3'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => Pagina3())
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}