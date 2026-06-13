import 'package:flutter/material.dart';
import '../navigations/DrawerNavigation.dart';

class Pagina1 extends StatelessWidget {
  const Pagina1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 1')),
      drawer: MyDrawer(),
    );
  }
}