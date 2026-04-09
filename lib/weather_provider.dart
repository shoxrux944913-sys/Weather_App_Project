import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_application_weather/weather_entity.dart';
import 'package:flutter_application_weather/weather_local_data_source.dart';
import 'package:flutter_application_weather/weather_remote_data_source.dart';
import 'package:flutter_application_weather/weather_schema_isar.dart'; 
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

final weatherProvider = AsyncNotifierProvider<WeatherProvider, WeatherEntity?>(
  WeatherProvider.new,
);

final isarProvider = Provider<Isar>((ref) {
  throw UnimplementedError();
});

final dioProvider = Provider<Dio>((ref) => Dio());

final localDataSourceProvider = Provider<WeatherLocalDataSource>((ref) {
  final isar = ref.watch(isarProvider);
  return WeatherLocalDataSource(isar);
});

final remoteDataSourceProvider = Provider<WeatherRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return WeatherRemoteDataSourceImpl(dio); 
});

class WeatherProvider extends AsyncNotifier<WeatherEntity?> {
  
  @override
  FutureOr<WeatherEntity?> build() async {
    final local = ref.watch(localDataSourceProvider);
    final cachedWeather = await local.getLastWeather();

    if (cachedWeather != null) {
      return WeatherEntity(
        city: cachedWeather.city,
        temperature: cachedWeather.temperature,
        descreption: cachedWeather.descreption,
        iconCode: cachedWeather.iconCode,
      );
    }
    return null;
  }

  Future<void> fetchWeather(String city) async {
    state = const AsyncLoading();

    final remote = ref.read(remoteDataSourceProvider);
    final local = ref.read(localDataSourceProvider);

    try {
      // 1. Получаем модель из сети
      final model = await remote.getRawWeather(city);

      // 2. Используем твой метод toEntity() из файла weather_model.dart
      final entity = model.toEntity();

      // 3. Создаем объект специально для Isar (Схема)
      final schema = WeatherSchemaIsar()
        ..city = entity.city
        ..temperature = entity.temperature
        ..descreption = entity.descreption
        ..iconCode = entity.iconCode
        ..createdAt = DateTime.now();

      // 4. Сохраняем схему в базу
      await local.saveWeather(schema);

      // 5. Отправляем Entity в эфир для экрана
      state = AsyncData(entity);
      
    } catch (e, stack) {
      state = AsyncError(e, stack);
     
    }
  }
}