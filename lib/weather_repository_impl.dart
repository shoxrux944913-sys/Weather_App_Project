import 'package:flutter_application_weather/weather_entity.dart';
import 'package:flutter_application_weather/weather_remote_data_source.dart';
import 'package:flutter_application_weather/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
 final WeatherRemoteDataSource remoteDataSource;

  WeatherRepositoryImpl(this.remoteDataSource);

  @override
  Future<WeatherEntity> getWeather(String city) async {
   try {
    final model = await remoteDataSource.getRawWeather(city);

    return model.toEntity();
   } catch (e) {
    throw Exception('Не удалось загрузить погоду в репозитории: $e');
   }
  }
}