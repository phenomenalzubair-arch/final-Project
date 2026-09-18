import 'package:finalproject/utils/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) {
        RouteGenerator.goToOnboarding(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilPlusInit(
      child: Scaffold(
        backgroundColor: const Color(0xff108244),
        body: SafeArea(
          child: Stack(
            children: [
              const Center(
                child: Text(
                  'Luxeyline',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontFamily: 'Georgia',
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
              const Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 24.0),
                  child: Text(
                    'Version 1.56.2',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}