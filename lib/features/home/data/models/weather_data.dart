
final class WeatherData {
  const WeatherData({
    required this.city,
    required this.temperatureCelsius,
  });

  final String city;
  final int temperatureCelsius;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is WeatherData &&
          other.city == city &&
          other.temperatureCelsius == temperatureCelsius;

  @override
  int get hashCode => Object.hash(city, temperatureCelsius);

  @override
  String toString() =>
      'WeatherData(city: $city, temperatureCelsius: $temperatureCelsius)';
}
