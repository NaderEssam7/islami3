import 'package:flutter/material.dart';
import 'package:islami2/core/moduls/sura_mudel.dart';
import 'package:islami2/core/theme/app_colors.dart';

class SuraDitalsScreen extends StatelessWidget {
  static const String routeNme="suraDetails";
  const SuraDitalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SuraData data=ModalRoute.of(context)!.settings.arguments as SuraData;
    return Scaffold(
      appBar: AppBar( backgroundColor: AppColors.scafoldBacckgriundColor,
        iconTheme: IconThemeData(
          color: AppColors.primaryColor,
        ),
        title:  Text(data.suraEn,style: TextStyle(color: AppColors.primaryColor),),
      ),
      backgroundColor: AppColors.scafoldBacckgriundColor,
      body: Column(
        children: [
          Row(
            children: [
              Image(image: AssetImage("assets/img_left_corner.png")),
              Expanded(child: Center(child: Text(data.suraAr,style: TextStyle(color: AppColors.primaryColor,fontSize: 24 ),))),
              Image(image: AssetImage("assets/img_right_corner.png")),
            ],
          ),
          Row(
            children: [
              Container(
                width: 400,
                  height: 400,
                  child: Center(child: Text("[2] بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ [1] الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ [3] الرَّحْمَنِ الرَّحِيمِ [4] مَالِكِ يَوْمِ الدِّينِ [5] إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ [6] اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ [7] صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّين",style: TextStyle(color: AppColors.primaryColor,fontSize: 28)))
    ),
            ],
          )
        ],
      ),
    );
  }
}
