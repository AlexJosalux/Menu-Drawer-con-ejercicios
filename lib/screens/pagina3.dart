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
            final jsonData = jsonDecode(snapshot.data!);
            
            final jsonFormateado = const JsonEncoder.withIndent('  ').convert(jsonData);

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                jsonFormateado,
                style: const TextStyle(
                  fontFamily: 'monospace', 
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            );
          } else {
            return const Center(child: Text('Sin datos'));
          }
        },
      ),
    );
  }
}