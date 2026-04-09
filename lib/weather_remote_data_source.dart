import 'package:dio/dio.dart';
import 'package:flutter_application_weather/weather_model.dart';

abstract class WeatherRemoteDataSource {
  Future<WeatherModel> getRawWeather(String city); 
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final Dio dio;

  WeatherRemoteDataSourceImpl(this.dio);

    @override
      Future<WeatherModel> getRawWeather(String city) async {
       
      try {
       final response = await dio.get('https://api.openweathermap.org/data/2.5/weather',
       queryParameters: {
        'q': city,
        'appid': 'cd5b3359d6ed2879ce85b7117a83c428',
        'units': 'metric',
        'lang': 'ru',
       }
      );
      return WeatherModel.fromJson(response.data);
     } catch (e) {
      throw Exception('Ошибка при загрузке погоды: $e');
     }
   }
}