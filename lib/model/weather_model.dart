class WeatherModel {
  Location location;
  Current current;
  Forecast forecast;

  WeatherModel({
    required this.location,
    required this.current,
    required this.forecast,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      location: Location.fromJson(json['location']),
      current: Current.fromJson(json['current']),
      forecast: Forecast.fromJson(json['forecast']),
    );
  }
}

// ---------------- Location ----------------
class Location {
  String name;
  String region;
  String country;
  double lat;
  double lon;
  String localtime;

  Location({
    required this.name,
    required this.region,
    required this.country,
    required this.lat,
    required this.lon,
    required this.localtime,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      name: json['name'],
      region: json['region'],
      country: json['country'],
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      localtime: json['localtime'],
    );
  }
}

// ---------------- Current ----------------
class Current {
  double tempC;
  int humidity;
  int isDay;
  double windKph;
  double visiblity;
  double feelsLike;
  Condition condition;
  String lastUpdated;
  // new field

  Current({
    required this.tempC,
    required this.humidity,
    required this.isDay,
    required this.windKph,
    required this.visiblity,
    required this.feelsLike,
    required this.condition,
    required this.lastUpdated, // constructor
  });

  factory Current.fromJson(Map<String, dynamic> json) {
    return Current(
      tempC: (json['temp_c'] as num).toDouble(),
      humidity: json['humidity'],
      isDay: (json['is_day']),
      windKph: (json['wind_kph'] as num).toDouble(),
      visiblity: (json['vis_km']as num).toDouble(),
      feelsLike: (json['feelslike_c'] as num).toDouble(),
      condition: Condition.fromJson(json['condition']),
      lastUpdated: json['last_updated'], // parse from json
    );
  }
}

// ---------------- Condition ----------------
class Condition {
  String text;
  String icon;

  Condition({
    required this.text,
    required this.icon,
  });

  factory Condition.fromJson(Map<String, dynamic> json) {
    return Condition(
      text: json['text'],
      icon: json['icon'],
    );
  }
}

// ---------------- Forecast ----------------
class Forecast {
  List<ForecastDay> forecastday;

  Forecast({required this.forecastday});

  factory Forecast.fromJson(Map<String, dynamic> json) {
    var list = json['forecastday'] as List;
    List<ForecastDay> days =
    list.map((e) => ForecastDay.fromJson(e)).toList();
    return Forecast(forecastday: days);
  }
}

// ---------------- ForecastDay ----------------
class ForecastDay {
  String date;
  Day day;
  List<Hour> hour;

  ForecastDay({
    required this.date,
    required this.day,
    required this.hour,
  });

  factory ForecastDay.fromJson(Map<String, dynamic> json) {
    var hourList = json['hour'] as List;
    List<Hour> hours = hourList.map((e) => Hour.fromJson(e)).toList();
    return ForecastDay(
      date: json['date'],
      day: Day.fromJson(json['day']),
      hour: hours,

    );
  }
}

// ---------------- Day ----------------
class Day {
  double maxtempC;
  double mintempC;
  double avgtempC;
  Condition condition;

  Day({
    required this.maxtempC,
    required this.mintempC,
    required this.avgtempC,
    required this.condition,
  });

  factory Day.fromJson(Map<String, dynamic> json) {
    return Day(
      maxtempC: (json['maxtemp_c'] as num).toDouble(),
      mintempC: (json['mintemp_c'] as num).toDouble(),
      avgtempC: (json['avgtemp_c'] as num).toDouble(),
      condition: Condition.fromJson(json['condition']),
    );
  }
}

// ---- Hur ----


class Hour {

  String time;
  double tempC;
  Condition condition;

  Hour({
    required this.tempC,
    required this.time,
    required this.condition,
  });

  factory Hour.fromJson(Map<String, dynamic> json) {
    return Hour(

      tempC: (json['temp_c'] != null) ? (json['temp_c'] as num).toDouble() : 0.0,
      time: json['time'],
      condition: Condition.fromJson(json['condition']),
    );
  }
}



