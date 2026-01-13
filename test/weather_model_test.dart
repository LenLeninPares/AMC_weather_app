import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart'; // Make sure to adjust the import path to your actual weather.dart file

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a JSON response from OpenWeatherMap', () {
      // A realistic sample JSON response for Manila from the OpenWeatherMap API.
      final manilaWeatherJson = {
        "coord": {"lon": 120.98, "lat": 14.6},
        "weather": [
          {"id": 800, "main": "Clear", "description": "clear sky", "icon": "01d"}
        ],
        "base": "stations",
        "main": {
          "temp": 30.9,
          "feels_like": 35.9,
          "temp_min": 30.9,
          "temp_max": 30.9,
          "pressure": 1010,
          "humidity": 66
        },
        "visibility": 10000,
        "wind": {"speed": 3.6, "deg": 90},
        "clouds": {"all": 0},
        "dt": 1678886400,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1678834800,
          "sunset": 1678878000
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      };

      // Use the Weather.fromJson factory to create a Weather object.
      final weather = Weather.fromJson(manilaWeatherJson);

      // Verify that the created Weather object has the correct properties.
      expect(weather.city, 'Manila');
      expect(weather.temperature, 30.9);
      expect(weather.description, 'Clear');
      expect(weather.humidity, 66);
      expect(weather.windSpeed, 3.6);
    });

    test('should handle missing data in the JSON response', () {
      // A JSON response with some missing data.
      final incompleteJson = {
        "weather": [
          {"main": "Clouds"}
        ],
        "main": {
          "temp": 25.0
        },
        "wind": {}
      };

      // Use the Weather.fromJson factory to create a Weather object.
      final weather = Weather.fromJson(incompleteJson);

      // Verify that the created Weather object has the correct default values for missing properties.
      expect(weather.city, 'unknown');
      expect(weather.temperature, 25.0);
      expect(weather.description, 'Clouds');
      expect(weather.humidity, 0);
      expect(weather.windSpeed, 0.0);
    });
  });
}
