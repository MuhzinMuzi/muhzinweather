// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:weather_app/Models/weather_view_model.dart';
// import 'package:weather_app/View/weather_view.dart';


// class ManageCities extends StatelessWidget {

//    ManageCities({super.key});

//   @override
//   Widget build(BuildContext context) {

//     return  Scaffold(
//       backgroundColor: Colors.amberAccent,
//       body:Column(
//         children: [
//           Text("Manage Cities"),
//           TextFormField(
              
//               decoration: InputDecoration(
//                 prefixIcon: Icon(Icons.person),
//                 labelText: "Enter Location",
//                 fillColor: Colors.grey.shade200,
//                 labelStyle: TextStyle(color: Colors.grey),
//                 filled: true,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(20),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),

//             ElevatedButton(onPressed: (){
//               // provider.getcity(provider.searchController.text);  
//               Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>Weatherview(cityName: provider.wm!.name!, temp: '',)), (route)=>false
//                 );
                  
              
//             }, child: Text("Search"))
//         ],
//       ),
//     );
//   }
// }