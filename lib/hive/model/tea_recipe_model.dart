import 'package:hive_flutter/hive_flutter.dart';
part 'tea_recipe_model.g.dart';

@HiveType(typeId: 5)
class TeaRecipeModel {
  @HiveField(0)
  String name;
  @HiveField(1)
  String contry;
  @HiveField(2)
  String type;
  @HiveField(3)
  String description;
  TeaRecipeModel({
    required this.name,
    required this.contry,
    required this.type,
    required this.description,
  });
}
