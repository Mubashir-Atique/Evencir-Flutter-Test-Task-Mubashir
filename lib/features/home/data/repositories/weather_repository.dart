import '../../../../core/network/app_http_client.dart';
import '../models/weather_data.dart';


abstract interface class WeatherRepository {
  Future<WeatherData> fetchCurrentWeather();
}


class WeatherRepositoryImpl implements WeatherRepository {
  const WeatherRepositoryImpl(this._httpClient);

  final AppHttpClient _httpClient;

  static const _locationUrl = 'http://ip-api.com/json/';

  static String _weatherUrl(double lat, double lon) =>
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=$lat'
      '&longitude=$lon'
      '&current=temperature_2m'
      '&temperature_unit=celsius';

  @override
  Future<WeatherData> fetchCurrentWeather() async {
    final locationJson = await _httpClient.get(_locationUrl);
    final city = locationJson['city'] as String;
    final lat = (locationJson['lat'] as num).toDouble();
    final lon = (locationJson['lon'] as num).toDouble();

    final weatherJson = await _httpClient.get(_weatherUrl(lat, lon));
    final current = weatherJson['current'] as Map<String, dynamic>;
    final tempRaw = (current['temperature_2m'] as num).toDouble();

    return WeatherData(
      city: city,
      temperatureCelsius: tempRaw.round(),
    );
  }
}
