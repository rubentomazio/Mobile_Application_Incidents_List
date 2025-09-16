import 'package:flutter/material.dart';
import 'package:projeto/bloc/ListaIncidente.dart';

class EditarIncidenteScreen extends StatefulWidget {
  EditarIncidenteScreen({Key key, this.listaIncidente, this.index}) : super(key: key);
  final ListaIncidente listaIncidente;
  final int index;

  @override
  State<StatefulWidget> createState() => _CriarIncidenteScreenState();
}

class _CriarIncidenteScreenState extends State<EditarIncidenteScreen> {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text("Editar Incidente"),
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
                initialValue: widget.listaIncidente.getIncidenteAEditar().getTitulo(),
                validator: (val)  {
                  if (val.isEmpty) {
                    return 'Titulo obrigatório';
                  }

                  if (val.length > 25) {
                    return 'Titulo demasiado longo';
                  }

                  return null;
                },
                onSaved: (val) => widget.listaIncidente.getIncidenteAEditar().setTitulo(val)
            ),
            TextFormField(
              decoration: InputDecoration(
                icon: Icon(Icons.description),
                labelText: 'Descrição',
              ),
              initialValue: widget.listaIncidente.getIncidenteAEditar().getDescricao(),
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
              onSaved: (val) => widget.listaIncidente.getIncidenteAEditar().setDescricao(val),
            ),
            TextFormField(
                decoration: InputDecoration(
                  icon: Icon(Icons.home),
                  labelText: 'Morada (opcional)',
                ),
              initialValue: widget.listaIncidente.getIncidenteAEditar().getMorada(),
              validator: (val)  {
                if (val.length > 60) {
                  return 'Morada demasiado longa';
                }

                return null;
              },
              onSaved: (val) => widget.listaIncidente.getIncidenteAEditar().setMorada(val),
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
            Container(
              padding: EdgeInsets.all(15.0),
              child: FlatButton(
                color: Colors.blue,
                onPressed: () {
                  bool result = _submeter();
                  if (result == true) {
                    Navigator.pop(context, "O seu incidente foi editado com sucesso.");
                  }
                },
                child: Text(
                  "Editar Incidente",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      )
      ),
    );
  }
}
