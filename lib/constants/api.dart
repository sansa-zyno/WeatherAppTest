class Api {
  static String get baseUrl {
    return "https://api.weatherapi.com/v1/current.json";
  }

  static String currentWeather({required String key}) => '/current.json?key=$key&q=Nigeria&aqi=no';
  static String marineWeather({required String key}) => '/marine.json?key=$key&q=Nigeria&days=1';
  static String futureWeather({required String key}) => '/future.json?key=$key&q=Nigeria&dt=2025-11-14';
}
