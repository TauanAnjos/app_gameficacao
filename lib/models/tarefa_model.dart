import 'package:hive/hive.dart';

part 'tarefa_model.g.dart';

@HiveType(typeId: 0)
class TarefaModel extends HiveObject {
  @HiveField(0)
  String titulo;

  @HiveField(1)
  String descricao;

  @HiveField(2)
  int pontos;

  @HiveField(3)
  int? dataCriacaoMillis;

  @HiveField(4)
  bool concluida;

  @HiveField(5)
  int? dataConclusaoMillis;

  @HiveField(6)
  int? prazoMillis;

  TarefaModel({
    required this.titulo,
    required this.descricao,
    required this.pontos,
    DateTime? dataCriacao,
    this.concluida = false,
    DateTime? dataConclusao,
    DateTime? prazo,
  }) : dataCriacaoMillis = dataCriacao?.millisecondsSinceEpoch,
       dataConclusaoMillis = dataConclusao?.millisecondsSinceEpoch,
       prazoMillis = prazo?.millisecondsSinceEpoch;

  DateTime? get dataCriacao => dataCriacaoMillis != null
      ? DateTime.fromMillisecondsSinceEpoch(dataCriacaoMillis!)
      : null;

  DateTime? get dataConclusao => dataConclusaoMillis != null
      ? DateTime.fromMillisecondsSinceEpoch(dataConclusaoMillis!)
      : null;

  DateTime? get prazo => prazoMillis != null
      ? DateTime.fromMillisecondsSinceEpoch(prazoMillis!)
      : null;

  set dataCriacao(DateTime? value) =>
      dataCriacaoMillis = value?.millisecondsSinceEpoch;

  set dataConclusao(DateTime? value) =>
      dataConclusaoMillis = value?.millisecondsSinceEpoch;

  set prazo(DateTime? value) => prazoMillis = value?.millisecondsSinceEpoch;
}
