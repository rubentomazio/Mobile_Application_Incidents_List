import 'package:flutter/material.dart';
import 'package:projeto/screens/ListaIncidenteScreen.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ListaIncidenteScreen(title: 'Lista de Incidentes'),
    );
  }
}