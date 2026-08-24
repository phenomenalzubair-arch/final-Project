import 'package:finalproject/Screen/signup.dart';
import 'package:finalproject/Screen/welcomeback.dart';
import 'package:flutter/material.dart';


class RouteGenerator {
  static const splash = "/";
  static const login = "/login";
  static const home = "/home";
  static const profile = "/profile";
  static const setting = "/settings";

  RouteGenerator._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const SignInScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const Signup());
     
      default:
        return MaterialPageRoute(builder: (_) => const SignInScreen());
    }
  }
}
