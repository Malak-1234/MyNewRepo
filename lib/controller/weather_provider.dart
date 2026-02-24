import 'package:flutter/material.dart';
import 'package:my_weather_app/model/weather_model.dart';
import 'package:my_weather_app/service/dio_service.dart';

class WeatherProvider extends ChangeNotifier {
  final DioService dioService = DioService();
  WeatherModel? weatherModel;
  bool isLoading = false;
  String? error;
  bool get hasDate => weatherModel != null;

Future<void> fetchWeatherData() async{
  isLoading = true;
  error = null;
  notifyListeners();

  }

}