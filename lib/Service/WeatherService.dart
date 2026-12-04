import 'package:dio/dio.dart';
import 'package:weather/Model/RegistrationModel.dart';
import 'package:weather/Model/WeatherModel.dart';

class Weatherservice {
  static Dio dio = Dio();

  static AddUser(
    String Name,
    String Email,
    String Phone,
    String Password,
  ) async {
    Response response = await dio.post(
      "https://elsewedyteam.runasp.net/api/Register/AddUser",
      data: {
        "Name": Name,
        "Email": Email,
        "Phone": Phone,
        "Password": Password,
      },
    );

    return Registrationmodel.FromJson(response.data);
  }

  static LoginUser(String Email, String Password) async {
    Response response = await dio.post(
      "https://elsewedyteam.runasp.net/api/Login/CheckUser",
      data: {"Email": Email, "Password": Password},
    );

    return Registrationmodel.FromJson(response.data);
  }

  static ShowWeather() async {
    Response response = await dio.get(
      "https://iats.runasp.net/api/Country/GetCountries",
    );

    return Weathermodel.fromJson(response.data);
  }

  static SearchWeather(String name) async {
    Response response = await dio.get(
      "https://iats.runasp.net/api/Country/GetCountries",
      queryParameters: {"name": name},
    );

    return Weathermodel.fromJson(response.data);
  }
}
