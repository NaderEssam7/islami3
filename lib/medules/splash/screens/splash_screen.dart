import 'package:flutter/material.dart';
import 'package:islami2/core/theme/app_colors.dart';
import 'package:islami2/medules/layout/screens/layout_screens.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3),() {
Navigator.push(context, MaterialPageRoute(builder: (context) {
  return LayoutScreens();
},));
    },);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scafoldBacckgriundColor,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(child: Center(child: Image.asset("assets/logo.png"))),
            Image.asset("assets/Group 29 (1).png",width:252),

          ],
        ),
      ),
    );
  }
}
