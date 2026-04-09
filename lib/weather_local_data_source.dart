import 'package:isar/isar.dart';
import 'weather_schema_isar.dart';


class WeatherLocalDataSource {
 final Isar isar;
 WeatherLocalDataSource(this.isar);

 Future<void> saveWeather(WeatherSchemaIsar weather) async {
  await isar.writeTxn(() async {
    await isar.weatherSchemaIsars.clear();
   await isar.weatherSchemaIsars.put(weather);
  });
 } 

 Future<WeatherSchemaIsar?> getLastWeather() async {
  return await isar.weatherSchemaIsars.where().findFirst();
 }
}