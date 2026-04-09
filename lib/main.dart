import 'package:flutter/material.dart';
import 'package:flutter_application_weather/weather_provider.dart';
import 'package:flutter_application_weather/weather_schema_isar.dart';
import 'package:flutter_application_weather/weather_screen_home.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
WidgetsFlutterBinding.ensureInitialized(); 

 final dir = await getApplicationDocumentsDirectory();

 final isar = await Isar.open(
  [WeatherSchemaIsarSchema],
   directory: dir.path,
  );

  runApp(ProviderScope(
    overrides: [
      isarProvider.overrideWithValue(isar),
    ],
    child: const MaterialApp(home: WeatherScreenHome(),
     debugShowCheckedModeBanner: false,),
    
  ),
  );
}