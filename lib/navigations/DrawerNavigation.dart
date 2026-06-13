import 'package:flutter/material.dart';
import '../screens/pagina1.dart' as p1;
import '../screens/pagina2.dart' as p2;
import '../screens/pagina3.dart' as p3;

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          ListTile(
            title: const Text('Calculo de Salario'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const p1.Pagina1())
              );
            },
          ),
          ListTile(
            title: const Text('Calculo de Calorias'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const p2.Pagina2())
              );
            },
          ),
          ListTile(
            title: const Text('Lista VideoJuegos'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const p3.Pagina3())
              );
            },
          ),
        ],
      ),
    );
  }
}