import 'package:flutter/material.dart';
import 'package:islami2/core/theme/app_colors.dart';

class Sebha extends StatefulWidget {
   Sebha({super.key});

  @override
  State<Sebha> createState() => _SebhaState();
}

class _SebhaState extends State<Sebha> {
  int counter=1;

  @override
  Widget build(BuildContext context) {
    return  Container(
      width: double.infinity,
       decoration: BoxDecoration(image:DecorationImage(image: AssetImage("assets/Background (3).png",
       ),
        fit: BoxFit.cover
       ),


       ),
      child: Column(

        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("سبح اسم ربك الاعلي ",style: TextStyle(fontSize: 32,color:Colors.white,)),
          Padding(padding: EdgeInsetsGeometry.all(20)),
         Stack(
           alignment: Alignment.center,
           children: [

             Image(image: AssetImage("assets/SebhaBody 1.png"),width: 365,),
             Column(
               children: [
                 Text("سبحان الله ",style: TextStyle(fontSize: 25,color:Colors.white,)),
                 Text("$counter",style: TextStyle(fontSize: 25,color:Colors.white,)),
               ],
             ),
           ],
         ),
         SizedBox(height: 20,),
         ElevatedButton(
             onPressed: (

                 ) {
               counter++;
               setState(() {

               });

         }, child: Text("سبحان الله"))
        ],
      ),

    );



  }
}
