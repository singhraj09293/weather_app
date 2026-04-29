import 'package:flutter/material.dart';
import 'package:weather_app/models/forecast.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/service/weather_service.dart';

class WeatherProvider extends ChangeNotifier {
  final _service = WeatherService();
  Weather? weather;
  bool isLoading = false;
  bool isForecastLoading = false;
  String error = '';
  List<Forecast> forecast = [];
  List<Weather> citiesWeather = [];
  List<String> worldCities = [
    "Mumbai",
    "Delhi",
    "Bangalore",
    "Chennai",
    "Kolkata",
    "Hyderabad",
    "Pune",
    "Ahmedabad",
    "Jaipur",
    "Nagpur",
    "Surat",
    "Lucknow",
  ];
  bool _isFetchingCities = false;
  void fetchAllCities() async {
    if (_isFetchingCities) return;
    _isFetchingCities = true;
    if (citiesWeather.isEmpty) citiesWeather = [];

    for (String city in worldCities) {
      try {
        final weather = await _service.getWeather(city);
        citiesWeather.add(weather);
        notifyListeners();
      } catch (e) {
        print(e);
      }
    }
    _isFetchingCities = false;
    notifyListeners();
  }

  void fetchWeather(String cityName) async {
    isLoading = true;
    notifyListeners();

    try {
      weather = await _service.getWeather(cityName);
      error = '';
    } catch (e) {
      error = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  void fetchForecast(String cityName) async {
    isForecastLoading = true;
    notifyListeners();
    try {
      forecast = (await _service.getForecast(
        cityName,
      )).map((item) => Forecast.fromMap(item)).toList();

      error = '';
    } catch (e) {
      error = e.toString();
    }
    isForecastLoading = false;
    notifyListeners();
  }
}
