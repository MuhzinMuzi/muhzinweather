import 'dart:convert';
import 'dart:developer'; 
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:weather_app/Models/weather_model.dart'; 


class WeatherServices {
  final String apiKey = dotenv.get('API_KEY', fallback: ""); 
  
  final String weatherUrl = "https://api.openweathermap.org/data/2.5/weather";
  final String forecastUrl = "https://api.openweathermap.org/data/2.5/forecast";

  Future<WeatherModel> fetchWeather(String cityName) async {
    final url = Uri.parse("$weatherUrl?q=${Uri.encodeComponent(cityName)}&appid=$apiKey&units=metric");
    return _getResponse(url);
  }


  Future<WeatherModel> fetchByLocation(double lat, double lon) async {
    log("API REQUEST: Fetching current weather for Lat: $lat, Lon: $lon");
    final url = Uri.parse("$weatherUrl?lat=$lat&lon=$lon&appid=$apiKey&units=metric");
    return _getResponse(url);
  }

  Future<List<HourlyForecast>> fetchHourlyForecast(double lat, double lon) async {
    final url = Uri.parse("$forecastUrl?lat=$lat&lon=$lon&appid=$apiKey&units=metric");

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 15));
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        if (data['list'] != null && data['list'] is List) {
          final List list = data['list'];
          return list.take(8).map((item) => HourlyForecast.fromJson(item)).toList();
        } else {
          throw Exception('Forecast data is empty or malformed');
        }
      } else {
        throw _handleHttpError(response);
      }
    } catch (e) {
      log("FORECAST ERROR: $e");
      throw Exception('Strict Forecast Error: $e');
    }
  }

  Future<WeatherModel> _getResponse(Uri url) async {
    try {
      final response = await http.get(url).timeout(const Duration(seconds: 15));
      
      if (response.statusCode == 200) {
        return WeatherModel.fromJson(jsonDecode(response.body));
      } else {
        throw _handleHttpError(response);
      }
    } catch (e) {
      log("WEATHER ERROR: $e");
      throw Exception('Strict Weather Error: $e');
    }
  }

  Exception _handleHttpError(http.Response response) {
    try {
      final errorBody = jsonDecode(response.body);
      final message = errorBody['message'] ?? 'Unknown API Error';
      return Exception('Code ${response.statusCode}: $message');
    } catch (_) {
      return Exception('Network request failed with status: ${response.statusCode}');
    }
  }
}