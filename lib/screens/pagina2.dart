import 'package:flutter/material.dart';
import '../navigations/DrawerNavigation.dart';

class Pagina2 extends StatelessWidget {
  const Pagina2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculo de Calorias')),
      drawer: MyDrawer(),
      body:Cuerpo()

    );
  }
}
class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Calculo de Calorias diarias"),
        formulario(context)
      ],
    );
  }
}

Widget formulario(context){
  TextEditingController genero = TextEditingController();
  TextEditingController edad = TextEditingController();
  TextEditingController peso = TextEditingController();
  TextEditingController altura = TextEditingController();
  TextEditingController NivelActividad = TextEditingController();

  return(
    Column(children: [
      TextField(
        controller: genero,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("Género (Hombre/Mujer)")
        ),
      ),
      TextField(
        controller: peso,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("Peso (kg)")
        ),
      ),
      TextField(
        controller: altura,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("Altura (cm)")
        ),
      ),
      TextField(
        controller: edad,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("Edad (años)")
        ),
      ),
      TextField(
        controller: NivelActividad,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("Nivel de Actividad (Sedentario, Ligero, Moderado, Intenso)")
        ),
      ),
      
    ],)
  );
}

