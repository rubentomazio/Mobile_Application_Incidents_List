import 'package:flutter/material.dart';
import 'package:projeto/bloc/ListaIncidente.dart';

class DadosIncidenteScreen extends StatefulWidget {
  DadosIncidenteScreen({Key key, this.listaIncidente, this.index}) : super(key: key);
  final ListaIncidente listaIncidente;
  final int index;

  @override
  State<StatefulWidget> createState() => _CriarIncidenteScreenState();
}

class _CriarIncidenteScreenState extends State<DadosIncidenteScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  _CriarIncidenteScreenState();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text("Dados Incidente"),
      ),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(15.0),
          children: <Widget>[
            Text( 'Titulo: ' + widget.listaIncidente.getIncidenteAEditar( ).getTitulo( ),
              textAlign: TextAlign.left,
              style: TextStyle( fontSize: 16.0,
              ),
            ),
            Text( '',
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 18.0,
              ),
            ),
            Text( 'Descrição: ' + widget.listaIncidente.getIncidenteAEditar( ).getDescricao( ),
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 16.0,
              ),
            ),
            Text( '',
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 18.0,
              ),
            ),
            Text(
              'Morada: ' + widget.listaIncidente.getIncidenteAEditar( ).getMorada( ),
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 16.0,
              ),
            ),
            Text( '',
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 18.0,
              ),
            ),
            Text( 'Data: ' + widget.listaIncidente.getIncidenteAEditar().getData(),
              textAlign: TextAlign.left,
              style: TextStyle(
                  fontSize: 16.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
