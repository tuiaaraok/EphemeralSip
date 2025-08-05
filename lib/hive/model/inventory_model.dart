import 'package:hive_flutter/hive_flutter.dart';
part 'inventory_model.g.dart';

@HiveType(typeId: 3)
class InventoryModel {
  @HiveField(0)
  String name;
  @HiveField(1)
  String quantity;
  @HiveField(2)
  String expirationDate;
  InventoryModel({
    required this.name,
    required this.quantity,
    required this.expirationDate,
  });
}
