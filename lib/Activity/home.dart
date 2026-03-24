import 'package:flutter/material.dart';
import 'package:weather_icons/weather_icons.dart';
import '../Worker/worker.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // Weather data variables
  String location = "Loading...";
  String temp = "0";
  String air = "0";
  String humidity = "0";
  String description = "Scattered Clouds";
  // for search bar
  TextEditingController _searchController = TextEditingController();
  String city = "Delhi";

  // search function
  void _searchCity(String value) async {
    if (value.isEmpty) return;
    // Assume worker class is already imported
    Worker instance = Worker(location: value);
    await instance.getData();
    setState(() {
      location = instance.location;
      temp = instance.temp;
      air = instance.air;
      humidity = instance.humidity;
      description = instance.description;
      city = location;
      _searchController.clear();
    });
  }

  // Ensure we apply passed data only once
  bool _dataLoaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_dataLoaded) {
      // Safely get data from Loading screen arguments
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args != null && args is Map<String, dynamic>) {
        location = args['location'] ?? location;
        temp = args['temp'] ?? temp;
        air = args['air'] ?? air;
        humidity = args['humidity'] ?? humidity;
        description = args['description'] ?? description;
      }

      _dataLoaded = true; // mark data as applied
    }
  }

  @override
  Widget build(BuildContext context) {
    // Temporary UI to confirm data

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.blue.shade800, Colors.blue.shade300],
              ),
            ),
            child: Column(
              children: [
                // search bar
                Container(
                  padding: const EdgeInsets.all(8),
                  margin: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          // icon press ka action
                        },
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(2, 0, 5, 0),
                          child: const Icon(Icons.search),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: "Search $city",
                            border: InputBorder.none,
                          ),
                          onSubmitted: (value) => _searchCity(value),
                        ),
                      ),
                    ],
                  ),
                ),
                // weatherinfo card
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  margin: const EdgeInsets.symmetric(horizontal: 25),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      BoxedIcon(
                        WeatherIcons.cloud,
                        size: 40,
                        color: Colors.grey.shade700,
                      ),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            description,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            location,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // temp info container
                SizedBox(height: 10),
                Container(
                  height: 200,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 10,
                  ),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white.withOpacity(0.5),
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      BoxedIcon(
                        WeatherIcons.thermometer,
                        size: 40,
                        color: Colors.red.shade700,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [Text(temp), SizedBox(width: 5), Text("C")],
                      ),
                      
                    ],
                  ),
                ),
                Row(
                  children: [
                    Expanded(child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: Colors.white.withOpacity(0.5)
                      ),
                      margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          BoxedIcon(WeatherIcons.day_windy,size: 30,),
                          SizedBox(height: 10),
                          Text(air, style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),)
                        ],
                      ),
                    ),

                    ),
                    Expanded(child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white.withOpacity(0.5)
                      ),
                      margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          BoxedIcon(WeatherIcons.humidity,size: 30,),
                          SizedBox(height: 10),
                          Text("$humidity%", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),)
                        ],
                      ),
                    ),
                    ) ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
