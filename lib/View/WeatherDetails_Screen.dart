import 'package:flutter/material.dart';

class WeatherdetailsScreen extends StatelessWidget {
  dynamic country;
  WeatherdetailsScreen({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              color: const Color.fromARGB(255, 206, 167, 212),
              height: 500,
              width: 700,
              child: Card(
                color: const Color.fromARGB(255, 206, 167, 212),
                elevation: 20,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 100,
                      child: Image.network(
                        width: 100,
                        height: 100,
                        country["weatherImageUrl"],
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.broken_image);
                        },
                      ),
                    ),
                    SizedBox(height: 70),
                    Column(
                      children: [
                        Text("Weather: ${country["weatherCondition"]}"),
                        Text("Tempreature: ${country["tempreature"]} C"),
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
}
