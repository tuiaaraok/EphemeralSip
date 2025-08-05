// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'type_recipe_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TypeRecipeModelAdapter extends TypeAdapter<TypeRecipeModel> {
  @override
  final int typeId = 6;

  @override
  TypeRecipeModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TypeRecipeModel(
      type: fields[0] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TypeRecipeModel obj) {
    writer
      ..writeByte(1)
      ..writeByte(0)
      ..write(obj.type);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TypeRecipeModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
