// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:core';

class Forecast {
  final String dateTime;
  final double temperature;
  final String description;
  final String iconCode;
  final double windSpeed;
  final double pressure;
  Forecast({
    required this.dateTime,
    required this.temperature,
    required this.description,
    required this.iconCode,
    required this.windSpeed,
    required this.pressure,
  });

  factory Forecast.fromMap(Map<String, dynamic> map) {
    return Forecast(
      dateTime: map['dt_txt'],
      temperature: map['main']['temp'].toDouble(),
      description: map['weather'][0]['description'],
      iconCode: map['weather'][0]['icon'],
      windSpeed: map['wind']['speed'].toDouble(),
      pressure: map['main']['pressure'].toDouble(),
    );
  }
}
