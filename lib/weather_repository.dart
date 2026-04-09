import 'package:flutter_application_weather/weather_entity.dart';

abstract class WeatherRepository {
  Future<WeatherEntity> getWeather(String city); 

}