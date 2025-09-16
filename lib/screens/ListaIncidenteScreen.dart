import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:projeto/bloc/ListaFechado.dart';
import 'package:projeto/bloc/ListaIncidente.dart';
import 'package:projeto/screens/CriarIncidenteScreen.dart';
import 'package:projeto/screens/EditarIncidenteScreen.dart';
import 'package:projeto/screens/ListaFechadoScreen.dart';
import 'package:projeto/screens/DadosIncidenteScreen.dart';
import 'dart:math';

class ListaIncidenteScreen extends StatefulWidget {
  ListaIncidenteScreen({Key key, this.title}) : super(key: key);
  final String title;

  @override
  State<StatefulWidget> createState() => _ListaIncidenteScreenState();
}

class _ListaIncidenteScreenState extends State<ListaIncidenteScreen> {
  ListaIncidente _listaIncidente = new ListaIncidente();
  ListaFechado _listaIncidente2 = new ListaFechado();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  _mensagemSnackBar(String mensagem) {
    _scaffoldKey.currentState.showSnackBar(
        new SnackBar(
            content: new Text(mensagem),
            duration: const Duration(milliseconds: 2000)
        )
    );
  }

  _EditarIncidenteScreen(BuildContext context, ListaIncidente listaIncidente, int index) async {
    var mensagem = await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => EditarIncidenteScreen(listaIncidente: listaIncidente, index: index)
      ),
    );
    if (mensagem != null) {
      _mensagemSnackBar("$mensagem");
    }
  }

  _CriarIncidenteScreen(BuildContext context, ListaIncidente list) async {
    var mensagem = await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => CriarIncidenteScreen(listaIncidente: list)
      ),
    );
    if (mensagem != null) {
      _mensagemSnackBar("$mensagem");
    } else {
      _listaIncidente.incidenteAEditar(null);
    }
  }

  _ListaFechadoScreen(BuildContext context, ListaFechado list) async {
    var mensagem = await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => ListaFechadoScreen(listaFechado: list),
      ),
    );
    if (mensagem != null) {
      _mensagemSnackBar("$mensagem");
    }
  }

  _DadosIncidenteScreen(BuildContext context, ListaIncidente listaIncidente, int index) async {
    var mensagem = await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => DadosIncidenteScreen(listaIncidente: listaIncidente, index: index)
      ),
    );
    if (mensagem != null) {
      _mensagemSnackBar("$mensagem");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Column(children: <Widget>[
        Expanded(
            child: ListView.builder(
                itemCount: _listaIncidente.getIncidentes().length,
                itemBuilder: (context, index) {
                  return Slidable(
                    key: UniqueKey(),
                    actionExtentRatio: 0.25,
                    actionPane: SlidableStrechActionPane(),
                    dismissal: SlidableDismissal(
                      dismissThresholds: {
                        SlideActionType.primary: 0.0,
                        SlideActionType.secondary: 1.0,
                      },
                      child: SlidableDrawerDismissal(),
                      onDismissed: (actionType) {
                        if (actionType == SlideActionType.primary) {
                          setState(() {
                            if(_listaIncidente.getIncidentes()[index].foiFeito() == true){
                              _listaIncidente.getIncidentes()[index].setFechado(true);
                              _listaIncidente.removerIncidente( index );
                              _mensagemSnackBar("O seu incidente foi dado como fechado.");
                            } else {
                              _mensagemSnackBar("Este incidente ainda não se encontra resolvido, por isso não pode transitar para a lista dos fechados.");
                            }
                          });
                        }
                      },
                    ),
                    actions: <Widget>[
                      IconSlideAction(
                        caption: 'Fechado',
                        closeOnTap: true,
                        color: Colors.orange,
                        icon: Icons.list,
                      ),
                    ],
                    secondaryActions: <Widget>[
                      IconSlideAction(
                        caption: 'Editar',
                        closeOnTap: true,
                        color: Colors.blue,
                        icon: Icons.edit,
                        onTap: () {
                          _listaIncidente.incidenteAEditar(_listaIncidente.getIncidentes()[index]);
                          _EditarIncidenteScreen(context, _listaIncidente, index);
                        },
                      ),
                      IconSlideAction(
                        caption: 'Eliminar',
                        closeOnTap: true,
                        color: Colors.red,
                        icon: Icons.delete,
                        onTap: () {
                          setState(() {
                            _listaIncidente.removerIncidente(index);
                            _mensagemSnackBar("O incidente selecionado foi eliminado com sucesso.");
                          });
                        },
                      ),
                    ],
                    child: Card(
                        child: InkWell(
                          onTap: () {
                            _listaIncidente.incidenteAEditar(_listaIncidente.getIncidentes()[index]);
                            _DadosIncidenteScreen(context, _listaIncidente, index);
                          },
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
                                          color: _listaIncidente.getIncidentes()[index].foiFeito() == true
                                              ? Colors.green
                                              : Colors.black
                                      ),
                                    ),
                                  ],
                                ),
                                subtitle: Column(
                                  children: <Widget>[
                                    Text('Data: ' + _listaIncidente.getIncidentes()[index].getData().toString(),
                                      style: TextStyle(
                                          color: _listaIncidente.getIncidentes()[index].foiFeito() == true
                                              ? Colors.green
                                              : Colors.black
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                    ),
                  );
                }
                )
        ),
      ]
      ),
      floatingActionButton: Container(
        child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              RaisedButton(
                onPressed: () {
                  _ListaFechadoScreen(context, _listaIncidente2);
                },
                child: Icon(Icons.list),
                color: Colors.orange,
              ),
              Container(
                margin: EdgeInsets.only(left: 30),
                child: RaisedButton(
                  onPressed: () {
                    setState(() {
                      _listaIncidente.getIncidentes()[Random().nextInt(_listaIncidente.getIncidentes().length)].setFeito(true);
                      _mensagemSnackBar("Um dos seus incidentes foi dado como resolvido.");
                    });
                  },
                  child: Icon(Icons.playlist_add_check),
                  color: Colors.blue,
                  textColor: Colors.white,
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 30),
                child: FloatingActionButton(
                  onPressed: () {
                    _CriarIncidenteScreen(context, _listaIncidente);
                  },
                  child: Icon(Icons.add),
                ),
              ),
            ]),
      ),
    );
  }
}
