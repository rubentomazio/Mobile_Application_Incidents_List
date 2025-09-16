class Incidente {
  String titulo;
  String descricao;
  String morada;
  String data;
  bool feito;
  bool fechado;

  Incidente({this.titulo,
    this.descricao,
    this.morada = '',
    this.data,
    this.feito = false,
    this.fechado = false});

  void setTitulo(String titulo) {
    this.titulo = titulo;
  }

  void setDescricao(String descricao) {
    this.descricao = descricao;
  }

  void setMorada(String morada) {
    this.morada = morada;
  }

  void setData(String data) {
    this.data = data;
  }

  String getTitulo() {
    return this.titulo;
  }

  String getDescricao() {
    return this.descricao;
  }

  String getMorada() {
    return this.morada;
  }

  String getData() {
    return this.data;
  }

  bool foiFeito() {
    return this.feito;
  }

  void setFeito(bool feito) {
    this.feito = feito;
  }

  void setFechado(bool fechado) {
    this.fechado = fechado;
  }

  bool foiFechado() {
    return this.fechado;
  }
}
