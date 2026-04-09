import 'package:flutter/foundation.dart';
import 'package:flutter_application_weather/weather_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather_model.freezed.dart';
part 'weather_model.g.dart';

@freezed
class WeatherModel with _$WeatherModel {
  const WeatherModel._(); 

  const factory WeatherModel({
    @JsonKey(name: 'name') required String cityName,
    required MainModel main,
    required List<WeatherDescriptionModel> weather,
  }) = _WeatherModel;

  factory WeatherModel.fromJson(Map<String, dynamic> json) => _$WeatherModelFromJson(json);
  
  WeatherEntity toEntity() {
    return WeatherEntity(
      city: cityName,
      temperature: main.temp,
      descreption: weather[0].description, 
      iconCode: weather[0].icon,
    );
  } 
}

@freezed
class MainModel with _$MainModel {
  const factory MainModel({
    required double temp,
  }) = _MainModel;

  factory MainModel.fromJson(Map<String, dynamic> json) => _$MainModelFromJson(json);
}

@freezed
class WeatherDescriptionModel with _$WeatherDescriptionModel {
  const factory WeatherDescriptionModel({
    required String description,
    required String icon,
  }) = _WeatherDescriptionModel;

  factory WeatherDescriptionModel.fromJson(Map<String, dynamic> json) => _$WeatherDescriptionModelFromJson(json);
}
