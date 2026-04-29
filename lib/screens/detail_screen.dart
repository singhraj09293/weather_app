// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/provider/weather_provider.dart';

class DetailScreen extends StatefulWidget {
  final Weather weather;
  const DetailScreen({Key? key, required this.weather}) : super(key: key);

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String _selected = 'Today';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<WeatherProvider>(
        context,
        listen: false,
      ).fetchForecast(widget.weather.cityName);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    final description = _selected == 'Today'
        ? widget.weather.description
        : _selected == 'Tomorrow'
        ? provider.forecast[8].description
        : provider.forecast[16].description;

    final temperature = _selected == 'Today'
        ? widget.weather.temperature
        : _selected == 'Tomorrow'
        ? provider.forecast[8].temperature
        : provider.forecast[16].temperature;

    final iconCode = _selected == 'Today'
        ? widget.weather.iconCode
        : _selected == 'Tomorrow'
        ? provider.forecast[8].iconCode
        : provider.forecast[16].iconCode;
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 10),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Color(0xFF7B61FF),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.dashboard,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                  SizedBox(width: 40),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        Text(
                          _selected,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 10),
                        CircleAvatar(
                          backgroundColor: Color(0xFF7B61FF),
                          child: GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(20),
                                  ),
                                ),
                                builder: (context) => Container(
                                  height: 230,
                                  padding: EdgeInsets.all(20),
                                  child: Column(
                                    children: [
                                      GestureDetector(
                                        onTap: () => setState(() {
                                          _selected = 'today';
                                          Navigator.pop(context);
                                        }),
                                        child: Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.all(12),
                                          child: Text(
                                            'Today',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Divider(),
                                      GestureDetector(
                                        onTap: () => setState(() {
                                          _selected = 'Tomorrow';
                                          Navigator.pop(context);
                                        }),
                                        child: Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.all(12),
                                          child: Text(
                                            '2nd Day',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Divider(),
                                      GestureDetector(
                                        onTap: () => setState(() {
                                          _selected = 'Day after Tomorrow';
                                          Navigator.pop(context);
                                        }),
                                        child: Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.all(12),
                                          child: Text(
                                            '3rd Day',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                            child: Icon(
                              Icons.keyboard_arrow_down,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 30,
                      horizontal: 20,
                    ),
                    child: Container(
                      height: 450,
                      width: 300,
                      decoration: BoxDecoration(
                        color: Color(0xFF7B61FF),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/icons/$iconCode.png',
                            height: 200,
                          ),
                          SizedBox(height: 10),
                          Text(
                            widget.weather.cityName,
                            style: TextStyle(fontSize: 40, color: Colors.white),
                          ),
                          Text(
                            '${temperature.toStringAsFixed(1)}°C',
                            style: TextStyle(
                              fontSize: 60,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            description[0].toUpperCase() +
                                description.substring(1),
                            style: TextStyle(fontSize: 30, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Weather now',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.air,
                                  color: Color(0xFF7B61FF),
                                  size: 30,
                                ),
                                Text(
                                  'Wind',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 25,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            CircularPercentIndicator(
                              radius: 75,
                              lineWidth: 8.0,
                              percent: widget.weather.windSpeed / 20,
                              progressColor: Color(0xFF7B61FF),
                              backgroundColor: Colors.grey.shade300,
                              circularStrokeCap: CircularStrokeCap.round,
                              center: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 45,
                                    backgroundColor: Colors.white,
                                    child: Text(
                                      '${widget.weather.windSpeed.toStringAsFixed(0)}\nm/s',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.speed,
                                  color: Color(0xFF7B61FF),
                                  size: 30,
                                ),
                                Text(
                                  'Pressure',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 25,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),

                            CircularStepProgressIndicator(
                              totalSteps: 40,
                              height: 150,
                              currentStep:
                                  ((widget.weather.pressure / 1100) * 40)
                                      .clamp(0, 40)
                                      .toInt(),
                              stepSize: 5,
                              roundedCap: (_, __) => true,
                              selectedColor: Color(0xFF7B61FF),
                              unselectedColor: Colors.grey.shade300,
                              padding: 0.5,
                              width: 150,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 45,
                                    backgroundColor: Colors.white,
                                    child: Text(
                                      '${widget.weather.pressure.toStringAsFixed(0)}\nhPa',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
