// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:weather_app/Models/weather_model.dart';
// import 'package:weather_app/Models/weather_view_model.dart';
// import 'package:weather_app/View/manage_cities.dart';

// class Weatherview extends StatelessWidget {
//   final String temp;
//   final String cityName;
//    Weatherview({super.key, required this.cityName, required this.temp});



//   @override
//   Widget build(BuildContext context) {
    
//     return  Scaffold(
//       backgroundColor: Colors.blueAccent,
      
//       appBar: AppBar(
//         centerTitle: true,
//         backgroundColor: Colors.blueAccent,
//         leading: IconButton(onPressed: (){Navigator.push(context,MaterialPageRoute(builder: (context) => ManageCities()),
// );}, icon: Icon(Icons.add)),
//         title: Text(cityName,style: TextStyle(color: Colors.white),),
//         actions: [
//           // Spacer(),
//           IconButton(onPressed: (){}, icon: Icon(Icons.more_vert))
//         ],
//       ),
//       body: Padding(padding: EdgeInsetsGeometry.all(10),
      
//       child: Column(
        
//         children: [
//           SizedBox(
//             height: 100,
//           ),

//           //Temperature
//           Container(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(temp,style: TextStyle(fontSize: 28),),
//                 Text("Clear 30°C/23°C")
//               ],
//             ),
//           ),

//           //5day forecast

//         Container(
//           child: Column(
//             children: [
//               Row(
//                 children: [
//                   Icon(Icons.calendar_month),
//                   Text("5-Day forecast"),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Icon(Icons.cloudy_snowing),
//                   Text("Today"),
//                   Text("Haze"),
//                   Spacer(),
//                   Text("30°C/23°C"),
//                 ],
//               )
              
              
//               ],
//           ),

//         ),

// //24hrs forecast

//         ],
//       ),
      
//       ),


//     );
//   }
// }