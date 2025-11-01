import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:weatherappwithapi/Data/image_path.dart';
import 'package:weatherappwithapi/Utils/apptext.dart';
import 'package:weatherappwithapi/models/weather_respose_model.dart';
import 'dart:convert';
import 'package:weatherappwithapi/secrets/constants.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isLoaded = false;
  num? temp;
  num? press;
  num? hum;
  num? cover;
  String? cityName = '';

  bool _clicked = false;
  @override
  void initState() {
    super.initState();

    getCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController SearchController = TextEditingController();
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Container(
        width: size.width,
        height: size.height,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage(backgroundimg[1]),
          ),
        ),
        child: Stack(
          children: [
            _clicked == true
                ? Positioned(
                    top: 120,
                    left: 30,
                    right: 30,
                    child: Container(
                      // color: Colors.red,
                      height: 45,
                      child: TextFormField(
                        onFieldSubmitted: (String s) {
                          setState(() {
                            cityName = s;
                            getCityWeather(s);
                            isLoaded = false;
                          });
                        },
                        controller: SearchController,
                        decoration: InputDecoration(
                          label: Text('Search Location'),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  )
                : SizedBox(),
            Container(
              padding: EdgeInsets.only(top: 50, left: 20, right: 20),

              // color: Colors.yellow,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    height: 70,
                    // color: Colors.white,
                    child: Row(
                      children: [
                        Icon(Icons.location_pin, color: Colors.red, size: 39),
                        SizedBox(width: 5),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Apptext(
                              data: cityName ?? 'Loading...',

                              fontSize: 18,
                              weight: FontWeight.bold,
                            ),
                            Apptext(data: '', weight: FontWeight.w400),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        _clicked = !_clicked;
                      });
                    },
                    icon: Icon(Icons.search, size: 29),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment(0, -0.4),
              child: SizedBox(
                // color: Colors.white,
                width: 250,
                height: 250,
                child: Image.asset(imagePath[6]),
              ),
            ),
            Visibility(
              visible: isLoaded,

              replacement: Center(child: CircularProgressIndicator()),
              child: Align(
                alignment: Alignment(0, 0.2),
                child: SizedBox(
                  height: 100,
                  // color: Colors.yellow,
                  child: Column(
                    children: [
                      Apptext(
                        data: '${temp?.toStringAsPrecision(3)} C',
                        fontSize: 25,
                        weight: FontWeight.w500,
                      ),
                      Apptext(data: cover.toString()),
                      Apptext(data: DateTime.november.toString()),
                    ],
                  ),
                ),
              ),
            ),

            Align(
              alignment: Alignment(0, 0.9),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.circular(20),
                ),
                height: 200,
                width: 300,

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Image.asset(imagePath[1], height: 50),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Apptext(
                                  data: 'Temp Max',
                                  color: Colors.white,
                                  weight: FontWeight.bold,
                                ),
                                Apptext(
                                  data: '21 C',
                                  color: Colors.white,
                                  weight: FontWeight.w300,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(width: 15),
                        Row(
                          children: [
                            Image.asset(imagePath[1], height: 50),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Apptext(
                                  data: 'Temp Min',
                                  color: Colors.white,
                                  weight: FontWeight.bold,
                                ),
                                Apptext(
                                  data: '21 C',
                                  color: Colors.white,
                                  weight: FontWeight.w300,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Divider(
                      thickness: 0.3,
                      indent: 35,
                      endIndent: 30,
                      color: Colors.black,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Image.asset(imagePath[0], height: 50),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Apptext(
                                  data: 'Sun Rise',
                                  color: Colors.white,
                                  weight: FontWeight.bold,
                                ),
                                Apptext(
                                  data: '6 AM',
                                  color: Colors.white,
                                  weight: FontWeight.w300,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(width: 35),
                        Row(
                          children: [
                            Image.asset(imagePath[6], height: 50),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Apptext(
                                  data: 'Sun Set',
                                  color: Colors.white,
                                  weight: FontWeight.bold,
                                ),
                                Apptext(
                                  data: '6:30 PM',
                                  color: Colors.white,
                                  weight: FontWeight.w300,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  getCityWeather(String cityName) async {
    var client = http.Client();
    var uri = '${Constants().domain}q=$cityName&appid=${Constants().apiKey}';
    var url = Uri.parse(uri);

    var response = await client.get(url);

    if (response.statusCode == 200) {
      var data = response.body;
      var decodedData = json.decode(data);
      print(data);
      updateUI(data);
      setState(() {
        isLoaded = true;
      });
    } else {
      print(response.statusCode);
    }
  }

  Future<void> getCurrentLocation() async {
    LocationPermission permission;

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print('Location services are disabled');
      return;
    }
    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print('Location permission denied');
        return;
      }
    }
    // If permanently denied
    if (permission == LocationPermission.deniedForever) {
      print("Location permission permanently denied. Enable it from settings.");
      return;
    }

    var p = await Geolocator.getCurrentPosition();
    if (p != null) {
      print('lat: ${p.latitude} long: ${p.longitude}');
      getCurrentCityWeather(p);
    }
  }

  getCurrentCityWeather(Position position) async {
    var client = http.Client();
    var uri =
        '${Constants().domain}lat=${position.latitude}&lon=${position.longitude}&appid=${Constants().apiKey}';
    var url = Uri.parse(uri);

    var response = await client.get(url);

    if (response.statusCode == 200) {
      var data = response.body;
      var decodedData = json.decode(data);
      print(data);
      updateUI(decodedData);
      setState(() {
        isLoaded = true;
      });
    } else {
      print(response.statusCode);
    }
  }

  updateUI(var decodedData) {
    setState(() {
      if (decodedData == null) {
        temp = 0;
        press = 0;
        hum = 0;
        cover = 0;
        cityName = 'Not Available';
      } else {
        temp = decodedData['main']['temp'] - 273;
        press = decodedData['main']['pressure'];
        hum = decodedData['main']['humidity'];
        cover = decodedData['clouds']['all'];
        cityName = decodedData['name'];
      }
    });
  }
}
