import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:weather/Provider/WeatherProvider.dart';
import 'package:weather/View/WeatherDetails_Screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Weather", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
        actions: [Icon(Icons.search_rounded)],
      ),

      body: Consumer<Weatherprovider>(
        builder: (context, value, child) {
          if (value.getmodel == null) {
            value.GetWeather();
            return Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: value.getmodel!.country.length,
            itemBuilder: (context, index) {
              var weathers = value.getmodel!.country[index];
              var name = weathers["name"];
              var tempreature = weathers["tempreature"];
              var countryImageUrl = weathers["countryImageUrl"];

              return Column(
                children: [
                  Card(
                    elevation: 20,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                WeatherdetailsScreen(country: weathers),
                          ),
                        );
                      },
                      child: ListTile(
                        leading: Image.network(
                          countryImageUrl,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(Icons.broken_image);
                          },
                        ),
                        title: Text(name),
                        subtitle: Text("$tempreature C"),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
