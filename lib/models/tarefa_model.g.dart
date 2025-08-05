// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tarefa_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TarefaModelAdapter extends TypeAdapter<TarefaModel> {
  @override
  final int typeId = 0;

  @override
  TarefaModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TarefaModel(
      titulo: fields[0] as String,
      descricao: fields[1] as String,
      pontos: fields[2] as int,
      concluida: fields[4] as bool,
    )
      ..dataCriacaoMillis = fields[3] as int?
      ..dataConclusaoMillis = fields[5] as int?
      ..prazoMillis = fields[6] as int?;
  }

  @override
  void write(BinaryWriter writer, TarefaModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.titulo)
      ..writeByte(1)
      ..write(obj.descricao)
      ..writeByte(2)
      ..write(obj.pontos)
      ..writeByte(3)
      ..write(obj.dataCriacaoMillis)
      ..writeByte(4)
      ..write(obj.concluida)
      ..writeByte(5)
      ..write(obj.dataConclusaoMillis)
      ..writeByte(6)
      ..write(obj.prazoMillis);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TarefaModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
