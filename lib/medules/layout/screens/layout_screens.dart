import 'package:flutter/material.dart';
import 'package:islami2/homeScreen/BigHome.dart';

class LayoutScreens extends StatelessWidget {
  const LayoutScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFF202020),
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child:
              Container(
                  width: 300,
                  child: Image(image: AssetImage("assets/Group 31.png"))),

            ),
            Expanded(
              child: Center(
                  child:
                  PageView(
                      children: [
                        Container(
                          child: Column(
                            children: [
                              Container( child: Image(image: AssetImage("assets/welcome.png")),),
                              Container( child: Text("Welcome To Islmi App",style: TextStyle(color: Color(0XFFE2BE7F),fontSize: 24),)),
                            ],
                          ),
                        ) ,
                        Container(
                          child: Column(
                            children: [
                              Container( child: Image(image: AssetImage("assets/wlcome2.png")),),
                              Container( child: Text("We Are Very Excited To Have\n      You In Our Community",style: TextStyle(color: Color(0XFFE2BE7F),fontSize: 24),)),
                            ],
                          ),
                        ) ,
                        Container(
                          child: Column(
                            children: [
                              Container( child: Image(image: AssetImage("assets/Frame 3 (2).png")),),
                              Container( child: Text("Read, and your Lord is the Most Generous",style: TextStyle(color: Color(0XFFE2BE7F),fontSize: 20),)),
                            ],
                          ),
                        ),
                        Container(
                          child: Column(
                            children: [
                              Container( child: Image(image: AssetImage("assets/Frame 3 (6).png")),),
                              Container( child: Text("Read, and your Lord is the Most Generous",style: TextStyle(color: Color(0XFFE2BE7F),fontSize: 20),)),
                            ],
                          ),
                        ) ,
                        Container(
                          child: Column(
                            children: [
                              Container( child: Image(image: AssetImage("assets/last.png")),),
                              Container( child: Text("Read, and your Lord is the Most Generous",style: TextStyle(color: Color(0XFFE2BE7F),fontSize: 20),)),
                             SizedBox(height: 40,),
                             ElevatedButton(onPressed: (){
                               Navigator.push(context, MaterialPageRoute(builder: (context)=> Bighome() ));
                             }, child: Text('Next',style: TextStyle(color: Colors.amber,fontSize: 20),))
                            ],
                          ),
                        ),
                      ]
                  )
              ),
            ),
           

          ],
        ),
      ),
    );
  }
}