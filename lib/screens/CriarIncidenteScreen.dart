import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:projeto/bloc/ListaIncidente.dart';
import 'package:projeto/models/Incidente.dart';
import 'package:intl/intl.dart';

class CriarIncidenteScreen extends StatefulWidget {
  CriarIncidenteScreen({Key key, this.listaIncidente}) : super(key: key);
  final ListaIncidente listaIncidente;

  @override
  State<StatefulWidget> createState() => _CriarIncidenteScreenState();
}

class _CriarIncidenteScreenState extends State<CriarIncidenteScreen> {
  Incidente _incidente = new Incidente();
  final GlobalKey<FormState> _formKey = new GlobalKey<FormState>();
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  _CriarIncidenteScreenState();

  bool _submeter() {
    final FormState form = _formKey.currentState;

    if (!form.validate()) {
      return false;
    } else {
      form.save();
      return true;
    }
  }

  static DateTime now = DateTime.now();
  String data = DateFormat('dd-MM-yyyy – kk:mm:ss').format(now);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text("Adicionar Incidente"),
      ),
      body: SafeArea(
          child: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(15.0),
          children: <Widget>[
            TextFormField(
              decoration: InputDecoration(
                icon: Icon(Icons.create),
                labelText: 'Titulo',
              ),
              validator: (val)  {
                if (val.isEmpty) {
                  return 'Titulo obrigatório';
                }

                if (val.length > 25) {
                  return 'Titulo demasiado longo';
                }

                return null;
                },
              onSaved: (val) => _incidente.setTitulo(val),
            ),
            TextFormField(
              decoration: InputDecoration(
                icon: Icon(Icons.description),
                labelText: 'Descrição',
              ),
              validator: (val)  {
                if (val.isEmpty) {
                  return 'Descrição obrigatório';
                }

                if (val.length < 100) {
                  return 'Descrição demasiado curta';
                }

                if (val.length > 200) {
                  return 'Descrição demasiado longa';
                }

                return null;
              },
              onSaved: (val) => _incidente.setDescricao(val),
            ),
            TextFormField(
                decoration: InputDecoration(
                  icon: Icon(Icons.home),
                  labelText: 'Morada (opcional)',
                ),
                validator: (val)  {
                  if (val.length > 60) {
                    return 'Morada demasiado longa';
                  }

                  return null;
                },
                onSaved: (val) => _incidente.setMorada(val)
            ),
            Container(
              padding: EdgeInsets.all(15.0),
              child: FlatButton(
                color: Colors.blue,
                onPressed: () {
                  _incidente.setData(data);
                  bool result = _submeter();
                  if (result == true) {
                    widget.listaIncidente.adicionarIncidente(_incidente);
                    Navigator.pop(context, "O seu incidente foi submetido com sucesso.");
                  }
                },
                child: Text(
                  "Adicionar Incidente",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            )
          ],
        ),
      )),
    );
  }
}
