import 'package:flutter/material.dart';
import '../Worker/worker.dart';

class loading extends StatefulWidget {
  const loading({super.key});

  @override
  State<loading> createState() => _loadingState();
}

class _loadingState extends State<loading> {
  String city = "Delhi";

  void getWeather() async {
    Worker worker = Worker(location: "Bhopal");
    await worker.getData();

    // 1️⃣ Update UI variable
    setState(() {
      city = worker.location;
    });

    // 2️⃣ Navigate to Home screen
    Navigator.pushReplacementNamed(context, '/home', arguments: {
      "location": worker.location,
      "air": worker.air,
      "temp": worker.temp,
      "humidity": worker.humidity,
      "description": worker.description,
    });

    // 3️⃣ Debug: confirm data
    print("City from loading: ${worker.location}");
  }

  @override
  void initState() {
    super.initState();
    getWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(city),
      ),
    );
  }
}