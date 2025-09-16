import 'package:projeto/models/Incidente.dart';
import 'package:projeto/data/DataSource.dart';

class ListaIncidente {
  DataSource incidentes = DataSource.getInstance();
  Incidente incidenteToEdit = new Incidente();

  ListaIncidente() {
    Incidente limpeza = Incidente(
      titulo: 'Limpeza das Ruas',
      descricao: 'As ruas 1 e 2 têm que ser limpas ate ao final do mês e as ruas 3 e 4 têm que ser limpas ate ao dia 20',
      data: "15/03/2025 - 18:30:00",);
    incidentes.insert(limpeza);

    Incidente recolha = Incidente(
      titulo: 'Recolha dos Contentores',
      descricao: 'Os contentores das ruas 1 e 2 têm que ser recolhidos ate ao final do mês e os contentores das ruas 3 e 4 têm que ser recolhidos ate ao dia 20',
      data: "15/03/2025 - 16:00:00",);
    incidentes.insert(recolha);
  }

  void adicionarIncidente(Incidente incidente) {
    this.incidentes.insert(incidente);
  }

  void removerIncidente(int index) {
    this.incidentes.getAll().removeAt(index);
  }

  getIncidentes() {
    return incidentes.getAll();
  }

  void limparLista() {
    this.incidentes.clear();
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
