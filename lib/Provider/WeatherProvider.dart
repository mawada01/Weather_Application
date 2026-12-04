import 'package:flutter/widgets.dart';
import 'package:weather/Model/RegistrationModel.dart';
import 'package:weather/Model/WeatherModel.dart';
import 'package:weather/Service/WeatherService.dart';

class Weatherprovider extends ChangeNotifier {
  Registrationmodel? model;
  Registrationmodel? loginModel;
  Weathermodel? getmodel;

  Future<void> AddNewUser(
    String Name,
    String Email,
    String Phone,
    String Password,
  ) async {
    model = await Weatherservice.AddUser(Name, Email, Phone, Password);
    notifyListeners();
  }

  Future<void> Loginuser(String Email, String Password) async {
    loginModel = await Weatherservice.LoginUser(Email, Password);
    notifyListeners();
  }

  Future<void> GetWeather() async {
    getmodel = await Weatherservice.ShowWeather();
    notifyListeners();
  }

  Future<void> SearchWeather(String name) async {
    getmodel = await Weatherservice.SearchWeather(name);
    notifyListeners();
  }
}
