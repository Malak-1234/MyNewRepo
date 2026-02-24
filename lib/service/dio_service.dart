import 'package:dio/dio.dart';
import 'package:my_weather_app/model/weather_model.dart';

class DioService {
  static const url = 
    "http://api.weatherapi.com/v1/current.json?key=766ee56d37b34dc290c70303261301&q=cairo&aqi=no";

  final Dio dio = Dio();
  // 'Futrure' because function Needs Time
  Future<WeatherModel> getWeatherData() async{
    try {
      final response = await dio.get(url);
      if(response.statusCode == 200){
        return WeatherModel.fromJson(response.data);
      }
      else{
        throw Exception('error');
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}