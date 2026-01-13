import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart'; // Assuming this model is correctly defined

class WeatherService {
  static const String apiKey = '8244e9df5e88d7f2eb97ab8243c3a2ca';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    // Corrected the URL to properly include the API key and city name.
    final String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

    try {
      final http.Response response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        // Assuming your Weather model has a 'fromJson' factory constructor.
        return Weather.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('City not found. Please check the city name.');
      } else {
        // Provide more context in the error message.
        throw Exception('Failed to fetch weather data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      // Re-throw the exception to be handled by the caller.
      throw Exception('An error occurred while fetching weather data: $e');
    }
  }
}
