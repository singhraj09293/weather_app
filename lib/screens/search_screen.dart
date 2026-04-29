import 'dart:async'; // Timer lives here
import 'package:flutter/material.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/screens/detail_screen.dart';
import 'package:weather_app/service/weather_service.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // Controls the text field
  final TextEditingController _controller = TextEditingController();

  // The weather result after searching
  Weather? _result;

  // Loading and error states
  bool _isLoading = false;
  String _error = '';

  // Timer for debounce
  Timer? _debounce;

  // Service to call API
  final WeatherService _service = WeatherService();

  // Called every time user types something
  void _onSearchChanged(String query) {
    // Cancel the previous timer if user is still typing
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    // Start a new timer — waits 500ms after user stops typing
    _debounce = Timer(Duration(milliseconds: 500), () {
      if (query.isNotEmpty) {
        _search(query); // only search if field is not empty
      }
    });
  }

  // Actually calls the API
  void _search(String city) async {
    setState(() {
      _isLoading = true;
      _error = '';
      _result = null;
    });

    try {
      final weather = await _service.getWeather(city);
      setState(() {
        _result = weather;
      });
    } catch (e) {
      setState(() {
        _error = 'City not found!';
      });
    }
    setState(() {
      _isLoading = false;
    });
  }

  // Cleanup timer when screen is closed
  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xFF7B61FF),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'Search City',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: TextField(
                  controller: _controller,
                  onChanged: _onSearchChanged,
                  decoration: InputDecoration(
                    hintText: 'Search City',
                    hintStyle: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16.0),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Column(
                children: [
                  if (_isLoading)
                    CircularProgressIndicator(
                      backgroundColor: Color(0xFF7B61FF),
                    ),
                  if (_error.isNotEmpty) Text(_error),
                  if (_result != null)
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(weather: _result!),
                        ),
                      ),
                      child: Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Color(0xFF7B61FF),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _result!.cityName,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  _result!.description[0].toUpperCase() +
                                      _result!.description.substring(1),
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Image.asset(
                                  'assets/icons/${_result!.iconCode}.png',
                                  height: 60,
                                  width: 60,
                                ),
                                Text(
                                  '${_result!.temperature.toStringAsFixed(1)}°C',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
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
