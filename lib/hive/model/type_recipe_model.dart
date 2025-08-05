import 'package:hive_flutter/hive_flutter.dart';
part 'type_recipe_model.g.dart';

@HiveType(typeId: 6)
class TypeRecipeModel {
  @HiveField(0)
  String type;
  TypeRecipeModel({required this.type});
}
