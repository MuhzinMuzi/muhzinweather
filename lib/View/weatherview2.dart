import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/Models/weather_model.dart';
import 'package:weather_app/Services/location_services.dart';
import 'package:weather_app/Services/weather_services.dart'; 



class ViewWeatherApp extends StatefulWidget {
  const ViewWeatherApp({super.key});

  @override
  State<ViewWeatherApp> createState() => _MyWeatherAppState();
}

class _MyWeatherAppState extends State<ViewWeatherApp> {
  final TextEditingController _controller = TextEditingController();
  final WeatherServices _weatherServices = WeatherServices();
  final LocationService _locationService = LocationService();
  
  WeatherModel? weatherData;
  List<HourlyForecast> hourlyForecast = [];
  bool isLoading = false;
  String errorMessage = "";

  @override
  void initState() {
    super.initState();
    _getCurrentLocationWeather();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  Future<void> _getCurrentLocationWeather() async {
    setState(() {
      isLoading = true;
      errorMessage = "";
    });

    try {
      final position = await _locationService.getCurrentLocation();
      
      if (position != null) {
        debugPrint("STRICT GPS FIX: Lat ${position.latitude}, Lon ${position.longitude}()}");

        final results = await Future.wait([
          _weatherServices.fetchByLocation(position.latitude, position.longitude),
          _weatherServices.fetchHourlyForecast(position.latitude, position.longitude),
        ]);
        
        setState(() {
          weatherData = results[0] as WeatherModel;
          hourlyForecast = results[1] as List<HourlyForecast>;
          isLoading = false;
          errorMessage = ""; 
        });
      } else {
        setState(() {
          isLoading = false;
          errorMessage = "Location precision failed. Check GPS.";
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = e.toString().replaceAll("Exception: ", "");
      });
    }
  }

  void _getWeather(String city) async {
    if (city.isEmpty) return;
    setState(() {
      isLoading = true;
      errorMessage = "";
    });

    try {
      final data = await _weatherServices.fetchWeather(city);
      if (data.coord?.lat != null && data.coord?.lon != null) {
        final forecast = await _weatherServices.fetchHourlyForecast(
          data.coord!.lat!, 
          data.coord!.lon!,
        );

        setState(() {
          weatherData = data as WeatherModel?;
          hourlyForecast = forecast.cast<HourlyForecast>();
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = "City '$city' not found.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.fromARGB(255, 1, 56, 111), Color.fromARGB(255, 114, 161, 208)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildSearchBar(),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _getCurrentLocationWeather,
                  color: const Color.fromARGB(255, 255, 255, 255),
                  backgroundColor: const Color.fromARGB(255, 1, 56, 111),
                  child: _buildMainContent(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator(color: Colors.white));
    }

    if (errorMessage.isNotEmpty) {
      return ListView( 
        children: [
          SizedBox(height: MediaQuery.of(context).size.height * 0.3),
          const Icon(Icons.location_off_rounded, color: Colors.white70, size: 60),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(errorMessage, 
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 16)),
          ),
          Center(
            child: TextButton.icon(
              onPressed: _getCurrentLocationWeather,
              icon: const Icon(Icons.refresh, color: Colors.white),
              label: const Text("Retry GPS", style: TextStyle(color: Colors.white)),
            ),
          )
        ],
      );
    }

    if (weatherData == null) {
      return const Center(child: Text("Waiting for data...", style: TextStyle(color: Colors.white60)));
    }

    return _buildWeatherDetails();
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
      child: TextField(
        controller: _controller,
        onSubmitted: (value) => _getWeather(value),
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          hintText: "Search city...",
          prefixIcon: const Icon(Icons.search, color: Color.fromARGB(255, 1, 62, 122)),
          suffixIcon: IconButton(
            icon: const Icon(Icons.my_location, color: Color.fromARGB(255, 1, 56, 111)),
            onPressed: _getCurrentLocationWeather,
          ),
          filled: true,
          fillColor: Colors.white.withValues(alpha: 0.9),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
        ),
      ),
    );
  }

  Widget _buildWeatherDetails() {
    String lastUpdate = weatherData!.fetchedAt != null 
        ? DateFormat('hh:mm a').format(weatherData!.fetchedAt!) 
        : "Updated just now";

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Text(
            weatherData!.name ?? "Current Location",
            style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
          ),
          Text(
            "Last synced: $lastUpdate",
            style: const TextStyle(color: Colors.white54, fontSize: 12),
          ),
          
          if (weatherData!.weather != null && weatherData!.weather!.isNotEmpty)
            Image.network(
              "https://openweathermap.org/img/wn/${weatherData!.weather![0].icon}@4x.png",
              height: 160,
              errorBuilder: (_, __, ___) => const Icon(Icons.wb_cloudy, size: 100, color: Colors.white),
            ),

          Text(
            "${weatherData!.main?.temp?.round() ?? 0}°C",
            style: const TextStyle(color: Colors.white, fontSize: 80, fontWeight: FontWeight.w200),
          ),
          
          Text(
            weatherData!.weather?.first.description?.toUpperCase() ?? "",
            style: const TextStyle(color: Colors.white70, fontSize: 14, letterSpacing: 2),
          ),

          const SizedBox(height: 40),
          _buildHourlyForecastSection(),
          const SizedBox(height: 30),

          // Details Tile Box
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(vertical: 25),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha:0.15),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _detailTile(Icons.water_drop_outlined, "${weatherData!.main?.humidity ?? 0}%", "Humidity"),
                _detailTile(Icons.air_rounded, "${weatherData!.wind?.speed?.toStringAsFixed(1) ?? 0} m/s", "Wind"),
                _detailTile(Icons.thermostat_outlined, "${weatherData!.main?.tempMax?.round() ?? 0}°", "Max"),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildHourlyForecastSection() {
    if (hourlyForecast.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.0, vertical: 10),
          child: Text("Hourly Forecast", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 18)),
        ),
        SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: hourlyForecast.length,
            itemBuilder: (context, index) {
              final forecast = hourlyForecast[index];
              return Container(
                width: 90,
                margin: const EdgeInsets.only(right: 12, top: 5, bottom: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(forecast.time, style: const TextStyle(fontSize: 12, color: Colors.white70)),
                    Image.network(
                      "https://openweathermap.org/img/wn/${forecast.icon}.png", 
                      width: 45,
                      errorBuilder: (_, __, ___) => const Icon(Icons.help_outline, color: Colors.white),
                    ),
                    Text("${forecast.temp.round()}°", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _detailTile(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 28),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 12)),
      ],
    );
  }
}