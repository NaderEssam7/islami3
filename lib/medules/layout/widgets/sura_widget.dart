import 'package:flutter/material.dart';
import 'package:islami2/core/moduls/sura_mudel.dart';
import 'package:islami2/medules/sura_ditels/sura_ditals_screen.dart';

class SuraWidget extends StatelessWidget {
  final SuraData suraData;
  const SuraWidget({super.key,required this.suraData});


  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: () {
        Navigator.pushNamed(context, SuraDitalsScreen.routeNme,arguments: suraData);
      },
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Image(image: AssetImage("assets/icons/img_sur_number_frame.png"),width: 54,),
              Text((suraData.id+1).toString(),style: TextStyle(color: Colors.white),)
            ],
          ),
          SizedBox(width: 16,),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(suraData.suraEn,style: TextStyle(color: Colors.white,fontSize: 20),),
                Text(suraData.ayaNumber ,style: TextStyle(color: Colors.white),),
      
              ],
            ),
          ),
          Text(suraData.suraAr,style: TextStyle(color: Colors.white,fontSize: 22),),
        ],
      ),
    );;
  }
}
