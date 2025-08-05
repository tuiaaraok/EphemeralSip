import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
part 'ceremonie_model.g.dart';

@HiveType(typeId: 1)
class CeremonieModel {
  @HiveField(0)
  String name;
  @HiveField(1)
  String country;
  @HiveField(2)
  String time;
  @HiveField(3)
  String description;
  @HiveField(4)
  List<String> inventory;
  @HiveField(5)
  List<String> steps;
  CeremonieModel({
    required this.name,
    required this.country,
    required this.time,
    required this.description,
    required this.inventory,
    required this.steps,
  });
}
