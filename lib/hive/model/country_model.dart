import 'package:hive_flutter/hive_flutter.dart';
part 'country_model.g.dart';

@HiveType(typeId: 2)
class CountryModel {
  @HiveField(0)
  String county;
  CountryModel({required this.county});
}
