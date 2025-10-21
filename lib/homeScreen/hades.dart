import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami2/core/theme/app_colors.dart';

class Hades extends StatelessWidget {
  const Hades({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage("assets/Background (2).png")),

      ),
      child: Column(
        children: [
          Padding(padding:EdgeInsets.all(20) ),
          Row(
            children: [
              Image(image: AssetImage("assets/img_left_corner.png")),
            Expanded(child: Center(child: Text("Hades",style: TextStyle(color: AppColors.primaryColor,fontSize: 24),))),
              Image(image: AssetImage("assets/img_right_corner.png")),

            ],
          ),

          Expanded(
            child: CarouselSlider(
              options: CarouselOptions(height: 400.0),
              items: [1,2,3,4,5].map((i) {
                return Builder(
                  builder: (BuildContext context) {
                    return Container(
                        width: MediaQuery.of(context).size.width,
                        margin: EdgeInsets.symmetric(horizontal: 5.0),
                        decoration: BoxDecoration(
                            color: AppColors.primaryColor,
                        ),
                        child: Text('hades $i', style: TextStyle(fontSize: 22),)
                    );
                  },
                );
              }).toList(),
            ),
          )
        ],
      ),
    );
  }
}
