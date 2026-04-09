import 'package:flutter/material.dart';
import 'package:flutter_application_weather/weather_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WeatherScreenHome extends ConsumerStatefulWidget { // Сменили тип
  const WeatherScreenHome({super.key});

  @override
  ConsumerState<WeatherScreenHome> createState() => _WeatherScreenHomeState();
}

class _WeatherScreenHomeState extends ConsumerState<WeatherScreenHome> {
  final  controller = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stateWeather = ref.watch(weatherProvider);

    return Scaffold(
      extendBodyBehindAppBar: true, 
      appBar: AppBar(
        title: const Text('Weather App', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent, 
        elevation: 0,
      ),
      body: Stack(
        children: [
          Image.asset(
            'assets/images/image.jpg',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  TextField(
                    controller: controller,
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white, 
                      prefixIcon: const Icon(Icons.search, color: Colors.black),
                      hintText: 'Введите город', 
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onSubmitted: (value) {
                      if (value.isNotEmpty) {
                        ref.read(weatherProvider.notifier).fetchWeather(value);
                      }
                    },
                  ),
                  
                  const SizedBox(height: 200),

                  stateWeather.when(
                    data: (mydata) {
                      if (mydata == null) {
                        return const Text(
                          'Введите город',
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        );
                      }

                      return Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.black.withAlpha(100),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              mydata.city,
                              style: const TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              '${mydata.temperature.round()}°C',
                              style: const TextStyle(fontSize: 60, color: Colors.white),
                            ),
                            Text(
                              mydata.descreption,
                              style: const TextStyle(fontSize: 22, color: Colors.white70),
                            ),
                            const SizedBox(height: 10),
                            Image.network(
                              'https://openweathermap.org/img/wn/${mydata.iconCode}@2x.png',
                              width: 80,
                              height: 80,
                            ),
                          ],
                        ),
                      );
                    },
                    loading: () => const CircularProgressIndicator(color: Colors.white),

                    error: (err, stack) {
                      String errorMassage = 'Произошла ошибка';
                      IconData errorIcon = Icons.error_outline;

                      if (err.toString().contains('404')) {
                        errorMassage = 'Город не найден. Попробуйте другой';
                        errorIcon = Icons.location_off;
                      } else if (err.toString().contains('SocketException')) {
                        errorMassage = 'Проверьте интернет-соединение';
                        errorIcon = Icons.wifi_off;
                      }  

                      return Center(
                        child: Container(
                          
                          padding: const EdgeInsets.all(25),
                          decoration: BoxDecoration(
                            color: Colors.red.withAlpha(150),
                            borderRadius: BorderRadius.circular(20),
                          ),
                         
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(errorIcon, color: Colors.white, size: 45),
                             const SizedBox(height: 15),
                              Text(errorMassage, 
                               textAlign: TextAlign.center,   // ichidagi texks markazda bolishiga
                               style: const TextStyle(
                                color: Colors.white, fontSize: 20,
                                fontWeight: FontWeight.bold,
                                shadows: [
                                  Shadow(
                                    color: Colors.black,
                                    blurRadius: 5,
                                    offset: Offset(2, 2)
                                  ),                                  
                                ],
                                ), 
                              ),
                            ], 
                          ), 
                        ),
                      ); 
                    }
                  ),
                  
                 
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

