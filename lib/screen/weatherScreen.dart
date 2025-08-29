import 'dart:convert';
import 'dart:ui';
import 'package:shimmer_animation/shimmer_animation.dart';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_svg/svg.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  TextEditingController cityController = TextEditingController();
  GlobalKey key = GlobalKey();

  String country = '';
  String city = '';
  String temperature = "";
  String feelsLike = "";
  String windSpeed = "";
  String humidity = "";
  String visibility = "";
  String pressure = "";
  String uvIndex = "";
  String description = "";
  String icon = "";
  String localTime = "";
  String cloud = "";
  bool isLoading = false;

  final String apiKey = '291e2d051e624ed488974910240410';
  final String baseUrl = 'http://api.weatherapi.com/v1/current.json';

  fetchWeather() async {

    setState(() {
      isLoading = true;
    });

    final url = '$baseUrl?key=$apiKey&q=$city';
    final response = await http.get(
      Uri.parse(url),
      headers: {'accept': "application/json"},
    );

    final data = json.decode(response.body);

    setState(() {
      isLoading = false;
    });



    setState(() {
      city = 'City Name: ${data['location']["name"]}';
      country = 'Country Name: ${data['location']["country"]}';
      temperature = "${data['current']['temp_c']} °C";
      feelsLike = "Feels Like: ${data['current']['feelslike_c']} °C";
      windSpeed = "Wind Speed : ${data['current']['feelslike_c']} KM/H";
      humidity = "Humidity : ${data['current']['humidity']} %";
      visibility = "Visibility: ${data['current']['vis_km']} km";
      pressure = "Pressure: ${data['current']['pressure_mb']} mb";
      uvIndex = "UV Index: ${data['current']['uv']}";
      description = data['current']['condition']['text'];
      icon = "https:${data['current']['condition']['icon']}";
      localTime = "Local Time: ${data['location']['localtime']}";
      cloud = "Cloud : ${data['current']['cloud']}";

    });
  }

  @override
  Widget build(BuildContext context) {
    final responsiveHeight = MediaQuery.of(context).size.height;
    final responsiveWidth = MediaQuery.of(context).size.width;

    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/b.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        //backgroundColor: Color.fromRGBO(73, 160, 225, 1),
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('Weather App', style: TextStyle(color: Colors.white)),
          backgroundColor: Color.fromRGBO(90, 98, 148, 1),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.stretch,
              //: 14,
              children: [
                TextFormField(
                  textInputAction: TextInputAction.search,
                  controller: cityController,
                  key: key,
                  style: TextStyle(color: Colors.white, fontSize: 22),
                  cursorColor: Colors.white,
                  autofocus: true,

                  onTapOutside: (event) {
                    FocusScope.of(context).unfocus();
                  },
            
                  decoration: InputDecoration(
                    hintText: "Enter City Name",
                    hintStyle: TextStyle(color: Colors.white),
                    filled: true,
                    fillColor: Colors.white24,
                    border: OutlineInputBorder(),
                  ),
                ),
            
                SizedBox(height: 20),
            
                ElevatedButton(
                  onPressed: () {

                    setState(() {
                      city = cityController.text;
                    });
                    fetchWeather();




            
                    cityController.clear();



                  },
                  child:isLoading?CircularProgressIndicator(color: Colors.red,):Text('Get Weather'),
                ),
            
                SizedBox(height: 20),
            
                city.isEmpty
                    ? Text('no data', style: TextStyle(color: Colors.white))
                    : ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(14),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 110),
                          child:  isLoading?Shimmer(duration: Duration(seconds: 5),interval: Duration(seconds: 10),colorOpacity: 0.3,enabled: true,
                              child: Container(color: Color.fromRGBO(
                                  83, 101, 204, 1.0),height: 250,width: 250,)):Column(

                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              // Text(
                              //   "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}",
                              //   style: TextStyle(
                              //     color: Colors.white,
                              //     fontSize: 12,
                              //   ),
                              // ),

                             Image.network(icon, fit: BoxFit.cover),
                              Text(
                                temperature,
                                style: TextTheme.of(context).displayMedium?.copyWith(shadows: [
                                  Shadow(
                                    color: Colors.black,
                                    offset: Offset(2, 6),
                                    blurRadius: 4,
                                  )
                                ])
                              ),


                                  Text(city,style: TextTheme.of(context).bodyLarge,),
                                  Text(country,style: TextTheme.of(context).bodyLarge,),
                                  Text(feelsLike, style: TextTheme.of(context).bodyLarge,),
                                  Text(cloud, style: TextTheme.of(context).bodyLarge,),
                                  Text(humidity,style: TextTheme.of(context).bodyLarge,),
                                  Text(windSpeed, style: TextTheme.of(context).bodyLarge,),

                            ],
                          ),
                        ),
                      ),
                    ),
            
                // Text(city,style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),),
                // Text(country,style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),),
                // Text(visibility,style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),),
                // Text(localTime,style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold),),
                // Text(temperature,style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold),),
                // Text(feelsLike,style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),),
                // Text(windSpeed,style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),),
                // Text(humidity,style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),),
                // Text(uvIndex,style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),),
                // Text(pressure,style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),),
                // Text(cloud,style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
