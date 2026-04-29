import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weather_app/models/weather.dart';

class WeatherService {
  final String _baseUrl = "https://api.openweathermap.org/data/2.5/weather";
  final String _apiKey = "d497b9a81e97afe2132b8de2e562f119";

  Future<Weather> getWeather(String cityName) async {
    final url =
        "$_baseUrl?q=$cityName&appid=$_apiKey&units=metric";
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      return Weather.fromMap(decoded);
    } else {
      throw Exception('Failed to load weather data');
    }
  }
  Future<List<dynamic>> getForecast(String cityName)async{
    final url='https://api.openweathermap.org/data/2.5/forecast?q=$cityName&appid=$_apiKey&units=metric';
    final result=await http.get(Uri.parse(url));
    if(result.statusCode==200){
      final list=jsonDecode(result.body);
      return list['list'];
    }else{
      throw Exception('Failed to load forecast data');
    }
}
}