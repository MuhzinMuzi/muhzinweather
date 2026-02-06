import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weather_app/Models/weather_model.dart';

class WeatherServices {
  final String baseUrl = "https://api.openweathermap.org/data/2.5/weather?";
    final String weatherUrl = "https://api.openweathermap.org/data/2.5/weather?q={city_name}&appid=e981c4b8535f1b12adcc6f1e13e4fbc5&units=metric";



 final apiKey = "e981c4b8535f1b12adcc6f1e13e4fbc5";
 

 Future<WeatherModel> getWeather(String city) async{
          final response = await http.get(Uri.parse("${baseUrl}q=$city&appid=$apiKey&units=metric"));
   if (response.statusCode == 200) {
    // If the server returns an OK response, parse the JSON.
    return WeatherModel.fromJson(jsonDecode(response.body));
  } else {
    // If the server did not return an OK response, throw an exception.
    throw Exception('Failed to load post');
  }
}
   
   }

