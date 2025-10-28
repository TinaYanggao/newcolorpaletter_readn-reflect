import 'package:flutter/material.dart';
import 'weather_service.dart';
import 'weather_model.dart';

class WeatherScreen extends StatefulWidget {
  final String city;

  const WeatherScreen({super.key, this.city = "Bamban"});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherService _weatherService = WeatherService();
  late Future<Weather> _weatherFuture;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.text = widget.city;
    _weatherFuture = _weatherService.fetchWeather(widget.city);
  }

  void _searchWeather() {
    final city = _controller.text.trim();
    if (city.isEmpty) return;
    setState(() {
      _weatherFuture = _weatherService.fetchWeather(city);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // 🌤 Gradient background using your color palette
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFEF5350),
              Color(0xFFE5203A),
              Color(0xFF660F24),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // 🔍 Search bar
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        style: const TextStyle(color: Colors.white),
                        textInputAction: TextInputAction.search,
                        onSubmitted: (_) => _searchWeather(),
                        decoration: InputDecoration(
                          hintText: "Enter city name",
                          hintStyle: const TextStyle(color: Colors.white70),
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.15),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(
                                color: Colors.white.withOpacity(0.3)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide:
                            const BorderSide(color: Colors.white, width: 1),
                          ),
                          suffixIcon: IconButton(
                            icon:
                            const Icon(Icons.search, color: Colors.white),
                            onPressed: _searchWeather,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 🌦️ Weather display
              Expanded(
                child: FutureBuilder<Weather>(
                  future: _weatherFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          "Error loading weather:\n${snapshot.error}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      );
                    } else if (!snapshot.hasData) {
                      return const Center(
                        child: Text(
                          "No weather data found",
                          style: TextStyle(color: Colors.white, fontSize: 18),
                        ),
                      );
                    }

                    final weather = snapshot.data!;
                    return SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 20),
                          Text(
                            weather.cityName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 10),
                          // ☁️ Weather Icon
                          Image.network(
                            'https://openweathermap.org/img/wn/${weather.icon}@4x.png',
                            width: 160,
                            height: 160,
                            errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.wb_cloudy,
                              size: 120,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 10),
                          // 🌡 Temperature
                          Text(
                            "${weather.temperature.toStringAsFixed(1)}°C",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 80,
                              fontWeight: FontWeight.bold,
                              height: 1.0,
                            ),
                          ),
                          const SizedBox(height: 6),
                          // 🌥 Description
                          Text(
                            weather.description.toUpperCase(),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 20,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 40),

                          // 🌡 Info Card (Humidity + Wind)
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 32),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 20),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: Colors.white.withOpacity(0.25),
                                width: 1,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _weatherDetail(Icons.water_drop, "Humidity",
                                    "${weather.humidity}%"),
                                _weatherDetail(Icons.air, "Wind",
                                    "${weather.windSpeed.toStringAsFixed(1)} km/h"),
                              ],
                            ),
                          ),

                          const SizedBox(height: 40),

                          // 📊 Mini Forecast Placeholder (for UI only)
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 28),
                            padding: const EdgeInsets.symmetric(
                                vertical: 18, horizontal: 14),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              children: [
                                const Text(
                                  "24-Hour Forecast",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _forecastItem("Now", weather.icon,
                                        "${weather.temperature.toStringAsFixed(0)}°"),
                                    _forecastItem(
                                        "+3h", weather.icon, "—"),
                                    _forecastItem(
                                        "+6h", weather.icon, "—"),
                                    _forecastItem(
                                        "+9h", weather.icon, "—"),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _weatherDetail(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 30),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget _forecastItem(String time, String iconCode, String temp) {
    return Column(
      children: [
        Text(
          time,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
        const SizedBox(height: 6),
        Image.network(
          'https://openweathermap.org/img/wn/$iconCode.png',
          width: 40,
          height: 40,
          errorBuilder: (context, error, stackTrace) =>
          const Icon(Icons.wb_cloudy, color: Colors.white70, size: 28),
        ),
        const SizedBox(height: 4),
        Text(
          temp,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ],
    );
  }
}
