import '../core/constants/api_urls.dart';
import '../models/weather_model.dart';
import 'api_service.dart';

class WeatherService {
  static Future<WeatherModel> getWeather() async {
    final response = await ApiService.getRequest(ApiUrls.weather);

    return WeatherModel(
      cityName: 'Phnom Penh',
      temperature: 28.5,
      description: response['title'] ?? 'Cloudy',
    );
  }
}
