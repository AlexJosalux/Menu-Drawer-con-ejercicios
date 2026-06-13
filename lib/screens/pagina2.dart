import 'package:flutter/material.dart';
import '../navigations/DrawerNavigation.dart';

class Pagina2 extends StatelessWidget {
  const Pagina2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejercicio 2')),
      drawer: MyDrawer(),
    );
  }
}