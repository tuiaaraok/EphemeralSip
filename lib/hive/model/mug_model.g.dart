// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mug_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class MugModelAdapter extends TypeAdapter<MugModel> {
  @override
  final int typeId = 4;

  @override
  MugModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return MugModel(
      name: fields[0] as String,
      country: fields[1] as String,
      yearOfProduction: fields[2] as String,
      material: fields[3] as String,
      usedFor: fields[4] as String,
    );
  }

  @override
  void write(BinaryWriter writer, MugModel obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.country)
      ..writeByte(2)
      ..write(obj.yearOfProduction)
      ..writeByte(3)
      ..write(obj.material)
      ..writeByte(4)
      ..write(obj.usedFor);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MugModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
