class Weather {
  final String cityName;
  final String country;
  final double temperature;
  final String description;
  final double windSpeed;
  final double pressure;
  final String iconCode;

  Weather({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.description,
    required this.windSpeed,
    required this.pressure,                                                                         
    required this.iconCode,
  });

  factory Weather.fromMap(Map<String, dynamic> map) {
    return Weather(
      cityName: map['name'],
      country: map['sys']['country'], // nested
      temperature: map['main']['temp'].toDouble(), // nested + convert to double
      description: map['weather'][0]['description'], // list + nested
      windSpeed: map['wind']['speed'].toDouble(), // nested + convert to double
      pressure: map['main']['pressure']
          .toDouble(), // nested + convert to double
      iconCode: map['weather'][0]['icon'], // list + nested
    );
  }

}
