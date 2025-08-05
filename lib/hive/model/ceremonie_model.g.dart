// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ceremonie_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CeremonieModelAdapter extends TypeAdapter<CeremonieModel> {
  @override
  final int typeId = 1;

  @override
  CeremonieModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CeremonieModel(
      name: fields[0] as String,
      country: fields[1] as String,
      time: fields[2] as String,
      description: fields[3] as String,
      inventory: (fields[4] as List).cast<String>(),
      steps: (fields[5] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, CeremonieModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.country)
      ..writeByte(2)
      ..write(obj.time)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.inventory)
      ..writeByte(5)
      ..write(obj.steps);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CeremonieModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
