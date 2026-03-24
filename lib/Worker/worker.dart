import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'dart:convert';
class Worker {
  String location = "";
  String temp = "";
  String air = "";
  String humidity = "";
  String description = "";
  Worker({required this.location});
Future <void> getData() async{
  Response response = await get(Uri.parse("https://api.weatherapi.com/v1/current.json?key=c974a238cb084de086f22120261802&q=$location"));
Map<String, dynamic> data = jsonDecode(response.body);
location = data['location']['name'];
temp = data['current']['temp_c'].toString();
humidity = data['current']['humidity'].toString();
description = data['current']['condition']['text'];
air = data['current']['wind_kph'].toString();
print(location);
print(temp);
}
}