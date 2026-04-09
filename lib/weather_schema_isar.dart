import 'package:isar/isar.dart';

part 'weather_schema_isar.g.dart';
@collection
class WeatherSchemaIsar {
  Id id = Isar.autoIncrement;

  late String city;
  late double temperature;
  late String descreption;
  late String iconCode;

  @Index()
   DateTime createdAt = DateTime.now();
  
}