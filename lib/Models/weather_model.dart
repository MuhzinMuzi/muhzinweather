class WeatherModel {
  Coord? coord;
  List<Weather>? weather;
  String? base;
  Main? main;
  int? visibility;
  Wind? wind;
  Clouds? clouds;
  int? dt;
  Sys? sys;
  int? timezone;
  int? id;
  String? name;
  int? cod;
  
  DateTime? fetchedAt;

  WeatherModel({
    this.coord,
    this.weather,
    this.base,
    this.main,
    this.visibility,
    this.wind,
    this.clouds,
    this.dt,
    this.sys,
    this.timezone,
    this.id,
    this.name,
    this.cod,
    this.fetchedAt,
  });

  WeatherModel.fromJson(Map<String, dynamic> json) {
    fetchedAt = DateTime.now();
    
    coord = json['coord'] != null ? Coord.fromJson(json['coord']) : null;
    if (json['weather'] != null) {
      weather = <Weather>[];
      json['weather'].forEach((v) {
        weather!.add(Weather.fromJson(v));
      });
    }
    base = json['base'];
    main = json['main'] != null ? Main.fromJson(json['main']) : null;
    visibility = json['visibility'];
    wind = json['wind'] != null ? Wind.fromJson(json['wind']) : null;
    clouds = json['clouds'] != null ? Clouds.fromJson(json['clouds']) : null;
    dt = json['dt'];
    sys = json['sys'] != null ? Sys.fromJson(json['sys']) : null;
    timezone = json['timezone'];
    id = json['id'];
    name = json['name'];
    cod = json['cod'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (coord != null) data['coord'] = coord!.toJson();
    if (weather != null) {
      data['weather'] = weather!.map((v) => v.toJson()).toList();
    }
    data['base'] = base;
    if (main != null) data['main'] = main!.toJson();
    data['visibility'] = visibility;
    if (wind != null) data['wind'] = wind!.toJson();
    if (clouds != null) data['clouds'] = clouds!.toJson();
    data['dt'] = dt;
    if (sys != null) data['sys'] = sys!.toJson();
    data['timezone'] = timezone;
    data['id'] = id;
    data['name'] = name;
    data['cod'] = cod;
    data['fetchedAt'] = fetchedAt?.toIso8601String();
    return data;
  }
}

class HourlyForecast {
  final String time;
  final double temp;
  final String icon;
  final DateTime rawDateTime;

  HourlyForecast({
    required this.time,
    required this.temp,
    required this.icon,
    required this.rawDateTime,
  });

  factory HourlyForecast.fromJson(Map<String, dynamic> json) {
    final dateTime = DateTime.fromMillisecondsSinceEpoch((json['dt'] as int) * 1000);
    final hour = dateTime.hour;
    final amPm = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    
    return HourlyForecast(
      time: "$displayHour $amPm",
      rawDateTime: dateTime,
      temp: (json['main']['temp'] as num).toDouble(),
      icon: json['weather'][0]['icon'] ?? "01d",
    );
  }
}

class Coord {
  double? lon;
  double? lat;
  Coord({this.lon, this.lat});
  Coord.fromJson(Map<String, dynamic> json) {
    lon = (json['lon'] as num?)?.toDouble();
    lat = (json['lat'] as num?)?.toDouble();
  }
  Map<String, dynamic> toJson() => {'lon': lon, 'lat': lat};
}

class Weather {
  int? id;
  String? main;
  String? description;
  String? icon;
  Weather({this.id, this.main, this.description, this.icon});
  Weather.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    main = json['main'];
    description = json['description'];
    icon = json['icon'];
  }
  Map<String, dynamic> toJson() => {'id': id, 'main': main, 'description': description, 'icon': icon};
}

class Main {
  double? temp;
  double? feelsLike;
  double? tempMin;
  double? tempMax;
  int? pressure;
  int? humidity;
  int? seaLevel;
  int? grndLevel;

  Main({this.temp, this.feelsLike, this.tempMin, this.tempMax, this.pressure, this.humidity, this.seaLevel, this.grndLevel});

  Main.fromJson(Map<String, dynamic> json) {
    temp = (json['temp'] as num?)?.toDouble();
    feelsLike = (json['feels_like'] as num?)?.toDouble();
    tempMin = (json['temp_min'] as num?)?.toDouble();
    tempMax = (json['temp_max'] as num?)?.toDouble();
    pressure = json['pressure'];
    humidity = json['humidity'];
    seaLevel = json['sea_level'];
    grndLevel = json['grnd_level'];
  }

  Map<String, dynamic> toJson() => {
    'temp': temp, 'feels_like': feelsLike, 'temp_min': tempMin,
    'temp_max': tempMax, 'pressure': pressure, 'humidity': humidity,
    'sea_level': seaLevel, 'grnd_level': grndLevel
  };
}

// --- ADDED MISSING CLASSES BELOW ---

class Wind {
  double? speed;
  int? deg;
  double? gust;
  Wind({this.speed, this.deg, this.gust});
  Wind.fromJson(Map<String, dynamic> json) {
    speed = (json['speed'] as num?)?.toDouble();
    deg = json['deg'];
    gust = (json['gust'] as num?)?.toDouble();
  }
  Map<String, dynamic> toJson() => {'speed': speed, 'deg': deg, 'gust': gust};
}

class Clouds {
  int? all;
  Clouds({this.all});
  Clouds.fromJson(Map<String, dynamic> json) {
    all = json['all'];
  }
  Map<String, dynamic> toJson() => {'all': all};
}

class Sys {
  int? type;
  int? id;
  String? country;
  int? sunrise;
  int? sunset;
  Sys({this.type, this.id, this.country, this.sunrise, this.sunset});
  Sys.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    id = json['id'];
    country = json['country'];
    sunrise = json['sunrise'];
    sunset = json['sunset'];
  }
  Map<String, dynamic> toJson() => {'type': type, 'id': id, 'country': country, 'sunrise': sunrise, 'sunset': sunset};
}