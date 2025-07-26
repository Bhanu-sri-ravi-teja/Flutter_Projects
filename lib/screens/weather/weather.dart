import 'package:demo/screens/weather/weatherapi.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather/weather.dart';
import 'dart:ui';

class WeatherCard extends StatefulWidget {
  const WeatherCard({super.key});

  @override
  State<WeatherCard> createState() => _WeatherCardState();
}

class _WeatherCardState extends State<WeatherCard> {
  final WeatherFactory _wf = WeatherFactory(OPENWEATHER_API_KEY);
  List<Weather> _forecast = [];
  Weather? _todayWeather;

  @override
  void initState() {
    super.initState();
    _fetchWeatherData();
  }

  void _fetchWeatherData() async {
    try {
      final today = await _wf.currentWeatherByCityName('Kakinada');
      final forecast = await _wf.fiveDayForecastByCityName('Kakinada');

      final filtered = <Weather>[];
      final seenDays = <String>{};

      for (var w in forecast) {
        final day = DateFormat('yyyy-MM-dd').format(w.date!);
        if (!seenDays.contains(day)) {
          seenDays.add(day);
          filtered.add(w);
        }
        if (filtered.length == 5) break;
      }

      filtered[0] = today;

      setState(() {
        _forecast = filtered;
        _todayWeather = today;
      });
    } catch (e) {
      print("Failed to load forecast: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: _forecast.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : PageView.builder(
              itemCount: _forecast.length,
              itemBuilder: (context, index) {
                return _weatherCard(_forecast[index], index == 0);
              },
            ),
    );
  }

  Widget _weatherCard(Weather weather, bool isToday) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 16.0),
      child: Container(
        width: double.infinity,
         height: MediaQuery.of(context).size.height * 0.33,
      
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0),
          image: DecorationImage(
            image: AssetImage(
              'assets/${getBackgroundImage(weather.weatherDescription, weather.date)}',
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    DateFormat("d MMMM, EEEE").format(weather.date!),
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    weather.areaName ?? "Location",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "${weather.temperature?.celsius?.toStringAsFixed(0)}°C",
                          style: const TextStyle(
                            fontSize: 44,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          weather.weatherDescription ?? "",
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _rowWithIcon(Icons.water_drop,
                            "Humidity: ${weather.humidity}%"),
                        _rowWithIcon(Icons.air,
                            "Wind: ${weather.windSpeed?.toStringAsFixed(1)} m/s"),
                        _rowWithIcon(Icons.speed,
                            "Pressure: ${weather.pressure} hPa"),
                        const SizedBox(height: 8),
                        if (isToday && _todayWeather != null) ...[
                          _rowWithIcon(Icons.wb_twilight,
                              "Sunrise: ${_formatTime(_todayWeather?.sunrise)}"),
                          _rowWithIcon(Icons.nightlight_round,
                              "Sunset: ${_formatTime(_todayWeather?.sunset)}"),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _rowWithIcon(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              style: _infoTextStyle(),
            ),
          ),
        ],
      ),
    );
  }

  TextStyle _infoTextStyle() {
    return const TextStyle(
      color: Colors.white,
      fontSize: 13,
      fontWeight: FontWeight.w400,
    );
  }

  String _formatTime(DateTime? time) {
    if (time == null) return "--:--";
    return DateFormat.jm().format(time);
  }

  String getBackgroundImage(String? description, DateTime? time) {
    if (description == null || time == null) return 'clear_day.jpg';

    final hour = time.hour;
    final isNight = hour < 6 || hour > 18;
    final desc = description.toLowerCase();

    if (desc.contains('rain')) {
      return isNight ? 'rain_night.jpg' : 'rain_day.jpg';
    } else if (desc.contains('cloud')) {
      return isNight ? 'cloudy_night.jpg' : 'cloudy_day.jpg';
    } else if (desc.contains('clear')) {
      return isNight ? 'clear_night.jpg' : 'clear_day.jpg';
    } else if (desc.contains('snow')) {
      return isNight ? 'snow_night.jpg' : 'snow_day.jpg';
    } else if (desc.contains('mist') ||
        desc.contains('fog') ||
        desc.contains('haze')) {
      return 'mist.jpg';
    }

    return 'thunderstorm.jpg';
  }
}
