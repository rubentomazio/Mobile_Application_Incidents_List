import 'package:projeto/models/Incidente.dart';
import 'package:projeto/data/DataSource.dart';

class ListaFechado {
  DataSource incidentes = DataSource.getInstance();
  Incidente incidenteToEdit = new Incidente();

  getIncidentes() {
    return incidentes.getAll();
  }

  void adicionarIncidente(Incidente incidente) {
    this.incidentes.insert(incidente);
  }

  void incidenteAEditar(Incidente incidente) {
    this.incidenteToEdit = incidente;
  }

  Incidente getIncidenteAEditar() {
    return this.incidenteToEdit;
  }

  void editarIncidente(Incidente incidente, int index) {
    this.incidentes.edit(incidente, index);
  }
}
