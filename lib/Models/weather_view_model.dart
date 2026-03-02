// import 'package:flutter/material.dart';
// import 'package:http/http.dart';
// import 'package:weather_app/Models/weather_model.dart';
// import 'package:weather_app/Services/weather_services.dart';



// class WeatherViewModel extends ChangeNotifier{
//   var apiService=WeatherServices();
//   bool isLoading = false;
//  WeatherModel? wm;
//  Main? m1;
//   final TextEditingController searchController = TextEditingController();

//   WeatherViewModel(){
//     getcity(searchController.text);
//   }

//   Future<void> getcity(city)async{
//     isLoading = true;
//     notifyListeners();
//     try{
       
//        wm =  await WeatherServices.fetchWeather(city,);
//        notifyListeners();
//     }catch(e){
//       debugPrint(e.toString());
//     }
//     isLoading = false;
//     notifyListeners();
//   }
  
// }