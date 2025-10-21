import 'package:flutter/material.dart';
import 'package:islami2/core/theme/app_colors.dart';
import 'package:islami2/homeScreen/Quran.dart';
import 'package:islami2/homeScreen/hades.dart';
import 'package:islami2/homeScreen/last_screen.dart';
import 'package:islami2/homeScreen/raduo.dart';
import 'package:islami2/homeScreen/sebha.dart';

class Bighome extends StatefulWidget {
  const Bighome({super.key});

  @override
  State<Bighome> createState() => _BighomeState();
}

class _BighomeState extends State<Bighome> {

  int selctedIndex=0;
  List<Widget>Screens=[
    Quran(),
    Hades(),
    Sebha(),
    Raduoo(),
    LastScreen(),



  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scafoldBacckgriundColor,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selctedIndex,
        onTap: (value) {
          selctedIndex=value;
          setState(() {

          });
        },
        type:  BottomNavigationBarType.fixed,
        backgroundColor: AppColors.primaryColor,
          selectedItemColor: AppColors.texitColor,
          items: [

            BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/icons/Vector.png")),label: ""),
            BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/icons/ic_hadeth.png")),label: ""),//
            BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/icons/ic_sebha.png")),label: ""),//
            BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/icons/ic_radio.png")),label: ""),//
            BottomNavigationBarItem(icon: ImageIcon(AssetImage("assets/icons/ic_time.png")),label: ""),


      ]),
      body: Screens[selctedIndex],
    );
  }
}
