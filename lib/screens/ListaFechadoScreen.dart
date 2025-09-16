import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:projeto/bloc/ListaFechado.dart';

class ListaFechadoScreen extends StatefulWidget {
  ListaFechadoScreen({Key key, this.listaFechado}) : super(key: key);
  final ListaFechado listaFechado;

  @override
  State<StatefulWidget> createState() => _ListaFechadoScreenState();
}

class _ListaFechadoScreenState extends State<ListaFechadoScreen> {
  ListaFechado _listaIncidente = new ListaFechado();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text("Incidentes Fechados"),
      ),
      body: Column(children: <Widget>[
        Expanded(
          child: ListView.builder(
            itemCount: _listaIncidente.getIncidentes().length,
            itemBuilder: (context, index) {
              return Slidable(
                actionPane: SlidableStrechActionPane(),
                  child: InkWell(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        ListTile(
                          title: Column(
                            children: <Widget>[
                              Text(
                                _listaIncidente.getIncidentes()[index].getTitulo(),
                                style: TextStyle(
                                    color: _listaIncidente.getIncidentes()[index].foiFechado() == true
                                        ? Colors.black
                                        : Colors.white
                                ),
                              ),
                            ],
                          ),
                          subtitle: Column(
                            children: <Widget>[
                              Text('Data: ' + _listaIncidente.getIncidentes()[index].getData().toString(),
                                style: TextStyle(
                                    color: _listaIncidente.getIncidentes()[index].foiFechado() == true
                                        ? Colors.black
                                        : Colors.white
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
              );
            },
          ),
        ),
      ],
      ),
    );
  }
}
