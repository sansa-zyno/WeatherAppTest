import '../models/current_weather_response.dart';
import '../constants/api.dart';
import '../models/future_weather_response.dart';
import '../models/marine_weather_response.dart';
import 'http.service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class WeatherService {
  static Future<CurrentWeatherResponse> getCurrentWeather() async {
    String apiKey = dotenv.env['API_KEY'] ?? '';
    final response = await HttpService.get(Api.currentWeather(key: apiKey));
    return CurrentWeatherResponse.fromJson(response.data);
  }

  static Future<MarineWeatherResponse> getMarineWeather() async {
    String apiKey = dotenv.env['API_KEY'] ?? '';
    final response = await HttpService.get(Api.marineWeather(key: apiKey));
    return MarineWeatherResponse.fromJson(response.data);
  }

  static Future<FutureWeatherResponse> getFutureWeather() async {
    String apiKey = dotenv.env['API_KEY'] ?? '';
    final response = await HttpService.get(Api.futureWeather(key: apiKey));
    return FutureWeatherResponse.fromJson(response.data);
  }
}
