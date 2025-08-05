import 'package:hive_flutter/hive_flutter.dart';
part 'mug_model.g.dart';

@HiveType(typeId: 4)
class MugModel {
  @HiveField(0)
  String name;
  @HiveField(1)
  String country;
  @HiveField(2)
  String yearOfProduction;
  @HiveField(3)
  String material;
  @HiveField(4)
  String usedFor;
  MugModel({
    required this.name,
    required this.country,
    required this.yearOfProduction,
    required this.material,
    required this.usedFor,
  });
}
