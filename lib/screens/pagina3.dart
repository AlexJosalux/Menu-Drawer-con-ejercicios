import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import '../navigations/DrawerNavigation.dart';

class Pagina3 extends StatelessWidget {
  const Pagina3({super.key});

  Future<String> _cargarVideojuegos() async {
    return await rootBundle.loadString('assets/data/videojuegos.json');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lista VideoJuegos')),
      drawer: MyDrawer(),
      body: FutureBuilder<String>(
        future: _cargarVideojuegos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: Text('Cargando...'));
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final Map<String, dynamic> jsonData = jsonDecode(snapshot.data!);
            final List<dynamic> videojuegos = jsonData['videojuegos'];
            final List<dynamic> dosVideojuegos = videojuegos.take(3).toList();

            return ListView.builder(
              itemCount: dosVideojuegos.length,
              itemBuilder: (context, index) {
                final juego = dosVideojuegos[index];
                
                return Card(
                  child: ListTile(
                    leading: Image.network(
                      juego['imagen'],
                      width: 60,
                      height: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.videogame_asset, size: 60);
                      },
                    ),
                    // DATO 2: Título
                    title: Text(
                      juego['titulo'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('Precio: \$${juego['precio']}'),
                  ),
                );
              },
            );
          } else {
            return const Center(child: Text('Sin datos'));
          }
        },
      ),
    );
  }
}