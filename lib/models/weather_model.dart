

class Weather {
  final String cityName;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;
  final int sunrise;
  final int sunset;
  


Weather({
      required this.cityName,
      required this.temperature,
      required this.description,
      required this.humidity,
      required this.windSpeed,
      required this.sunrise,
      required this.sunset});


      factory Weather.fromJson(Map<String, dynamic> json) {
      final weatherList = json['weather'] as List;
      final firstWeatherItem = weatherList[0];   

    return Weather(
    cityName: json['name'],
    // Use 'as num' to safely handle both int and double from API
    temperature: (json['main']['temp'] as num).toDouble(), 
    description: firstWeatherItem['description'], // Now this will work!
    humidity: json['main']['humidity'],
    windSpeed: (json['wind']['speed'] as num).toDouble(),
    sunrise: json['sys']['sunrise'],
    sunset: json['sys']['sunset'],
  );
}
}
