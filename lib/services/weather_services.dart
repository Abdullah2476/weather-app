import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/weather_modal.dart';

class WeatherServices {
  final String apiKey = '7355173a05728a66be8e5bf326a0ba5f';

  Future<Weather> fetchWeather(String cityName) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey',
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('failed to load Weather data');
    }
  }
}
