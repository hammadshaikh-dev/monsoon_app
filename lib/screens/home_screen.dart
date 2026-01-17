


import 'package:flutter/material.dart';
import 'package:monsoon_app/models/weather_model.dart';
import 'package:monsoon_app/models/weather_service.dart';
import 'package:monsoon_app/widgets/weather_card.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _controller = TextEditingController();

  bool isLoading = false;
  Weather? _weather;
 @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
Future<void> _getWeather() async {
    setState(() => isLoading = true);

try {
final weather = 
          await _weatherService.fetchWeather(_controller.text);

if (!mounted) return;

setState(()  {
  _weather = weather;
  isLoading = false;
});

} catch (_) {
  if (!mounted) return;

    setState(() => isLoading = false);
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Error fetching weather data'),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(

          gradient: _weather !=null && 
          _weather!.description.toLowerCase().contains('rain')
          ? const LinearGradient(
            colors: [Colors.grey, Colors.blue],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter)
          :_weather !=null && 
          _weather!.description.toLowerCase().contains('clear')
          ? const LinearGradient(
            colors: [Colors.orangeAccent, Colors.blueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter)
        : const LinearGradient(
            colors: [Colors.blue, Colors.lightBlueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter)),
        
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const SizedBox(height: 25,),

              const Text(
                  "Mausam App",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 25,),
                TextField(
                  controller: _controller,
                

                  style: const TextStyle(color: Colors.white),

                  decoration: InputDecoration(
                    hintText: "Enter city name",
                    hintStyle: const TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: const Color.fromARGB(84, 255, 255, 255),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none
                    )
                  ),
                ),
                
                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: _getWeather,
                  child: Text(
                    'get Weather', 
                    style: TextStyle(fontSize: 18),
                    ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(289, 125, 155, 170),
                    foregroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30))),
                      ),

                if (isLoading) 
                  Padding(padding : EdgeInsets.all(20), child: CircularProgressIndicator(color: Colors.white),),
                
                  if (_weather != null)

                  WeatherCard(weather: _weather!),
                
              ],
            ),
          ),
        ),
      )
    );
  }

}

