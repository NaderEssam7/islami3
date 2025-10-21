import 'package:flutter/material.dart';
import 'package:islami2/homeScreen/last_screen.dart';
import 'package:islami2/homeScreen/raduo.dart';
import 'package:islami2/medules/layout/screens/layout_screens.dart';
import 'package:islami2/medules/splash/screens/splash_screen.dart';
import 'package:islami2/medules/sura_ditels/sura_ditals_screen.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      routes: {

        "splash":(BuildContext _)=> SplashScreen(),
        "layout":(BuildContext _)=> LayoutScreens(),
        "Raduo":(BuildContext _)=> Raduoo(),
        "last":(BuildContext _)=> LastScreen(),

       "suraDetails":(BuildContext _)=> SuraDitalsScreen(),
      },
      home:SplashScreen() ,
    );
  }

  suraDetails() {}
}

