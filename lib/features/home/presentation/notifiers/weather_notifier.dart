import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/app_http_client.dart';
import '../../data/models/weather_data.dart';
import '../../data/repositories/weather_repository.dart';

part 'weather_notifier.g.dart';
@riverpod
Future<WeatherData> weather(Ref ref) async {
  const repository = WeatherRepositoryImpl( AppHttpClient());
  return repository.fetchCurrentWeather();
}
