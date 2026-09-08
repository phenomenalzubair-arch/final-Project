import 'package:finalproject/Screen/createnewpassword.dart';
import 'package:finalproject/Screen/forgotpassword.dart';
import 'package:finalproject/Screen/register.dart';
import 'package:finalproject/Screen/splash.dart';
import 'package:finalproject/Screen/verificationcode.dart';
import 'package:finalproject/Screen/welcomeback.dart';
import 'package:flutter/material.dart';

class RouteGenerator {
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const verification = '/verification';
  static const createPassword = '/create-password';
  static const home = '/home';

  RouteGenerator._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const Screen1());
      case login:
        return MaterialPageRoute(builder: (_) => const SignInScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const Register());
      case forgotPassword:
        return MaterialPageRoute(builder: (_) => const Forgotpassword());
      case verification:
        return MaterialPageRoute(builder: (_) => const Verification());
      case createPassword:
        return MaterialPageRoute(builder: (_) => const CreateNewPassword());
      case home:
        return MaterialPageRoute(builder: (_) => const SignInScreen());
      default:
        return MaterialPageRoute(builder: (_) => const SignInScreen());
    }
  }
}
