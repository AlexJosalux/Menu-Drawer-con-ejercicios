import 'package:flutter/material.dart';
import '../navigations/DrawerNavigation.dart';

void main(){
  runApp(Pagina1());
}

class Pagina1 extends StatelessWidget {
  const Pagina1({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Cuerpo(),
    );
  }
}

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculo de Salario")),
      drawer: MyDrawer(),
      body: Column(
        children: [
          Text("Calculo de Salario Neto"),
          formulario(context)
        ],
      ),
    );
  }
}

Widget formulario(context){
  TextEditingController salario = TextEditingController();
  TextEditingController pais = TextEditingController();

  return(
    Column(children: [
      TextField(
        controller: salario,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("Salario bruto")
        ),
      ),
      TextField(
        controller: pais,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("País (España, México, Argentina, Colombia)")
        ),
      ),
      ElevatedButton(
        onPressed: ()=> mostrarRespuesta(context, salario.text, pais.text), 
        child: Text("Calcular")
      )
    ],)
  );
}

void mostrarRespuesta(context, salario, pais){
  try {
    double salarioDouble = double.parse(salario);
    String resultado = calcularSalario(salarioDouble, pais);
    
    showDialog(
      context: context, 
      builder:(context) => AlertDialog(
        title: Text("Respuesta"),
        content: Text(resultado),
      )
    );
  } catch (e) {
    showDialog(
      context: context, 
      builder:(context) => AlertDialog(
        title: Text("Error"),
        content: Text("Opción no válida o dato incorrecto. Ingrese un salario válido y un país de la lista."),
      )
    );
  }
}

String calcularSalario(double salario, String pais){
  String paisimpuesto = pais.trim().toLowerCase();
  double tasa = 0;

  if (paisimpuesto == "españa" || paisimpuesto == "espana") {
    tasa = 0.21;
  } else if (paisimpuesto == "méxico" || paisimpuesto == "mexico") {
    tasa = 0.30;
  } else if (paisimpuesto == "argentina") {
    tasa = 0.35;
  } else if (paisimpuesto == "colombia") {
    tasa = 0.19;
  } else {
    throw Exception("País no válido");
  }

  double descuento = salario * tasa;
  double neto = salario - descuento;

  return "Salario neto: $neto\nMonto descontado: $descuento";
}