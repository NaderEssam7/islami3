import 'package:flutter/material.dart';
import 'package:islami2/core/constant/app_constant.dart';
import 'package:islami2/core/moduls/sura_mudel.dart';
import 'package:islami2/medules/layout/widgets/sura_widget.dart';

class Quran extends StatelessWidget {
  const Quran({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
     decoration: BoxDecoration(
       image: DecorationImage(image: AssetImage("assets/Background (2).png"))

     ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image(image: AssetImage("assets/Group 31.png"))),
            TextField(
              decoration: InputDecoration(
                hintText: "sura name",
                helperStyle: TextStyle(color: Colors.white),
                border:  OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24)
                )
              ),
            ),
            Text("Suras List",style: TextStyle(color: Colors.white,fontWeight:FontWeight.bold ),),
            SizedBox(height: 8),
            Expanded(

              child: ListView.separated(
                padding: EdgeInsets.all(8),
                itemCount: AppConstant.surahAr.length,
                itemBuilder: (context, index) {
                return  SuraWidget(suraData: SuraData(suraEn: AppConstant.surahEn[index] , ayaNumber:  AppConstant.ayaNum[index] , id: index, suraAr: AppConstant.surahAr[index]));
              },
                separatorBuilder: (context, index) {
                  return Divider(
                    height: 20,
                    endIndent: 20,
                    indent: 20,
                  );
                },
              ),

            )
          ],
        ),
      ),
    );
  }
}
