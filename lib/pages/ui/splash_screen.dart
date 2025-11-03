import 'package:flutter/material.dart';
import 'package:practice_apps/pages/home_page.dart';
import 'package:practice_apps/ui_helper/colors.dart';
import 'package:practice_apps/ui_helper/utils_text.dart';


class splash_screen extends StatefulWidget {
  const splash_screen({super.key});

  @override
  State<splash_screen> createState() => _splash_screenState();
}

class _splash_screenState extends State<splash_screen> {


  @override
  void initState() {

   Future.delayed(Duration(seconds: 3),(){

     Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>home_page()));
   });
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(

      backgroundColor: primary_color,

      body: Column(

        children: [


          Image(image: AssetImage("assets/images/logo.png")),
           const SizedBox(height: 20,),

          Text("Forecast",style: h1_text(text_color: Colors.white,font_size: 30,font_weight: FontWeight.w700),),

          Container(

            padding: EdgeInsets.symmetric(horizontal: 12,vertical: 12),
            alignment: Alignment.center,
            width: width*0.5,

            decoration: BoxDecoration(

              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
            ),
              child: Text("Weather",style: h1_text(text_color: Colors.amber,font_size: 30,font_weight: FontWeight.w700),)
          ),

          SizedBox(height: height*0.1,),

          CircularProgressIndicator(

            color: Colors.white,
          )


        ],
      ),


    );
  }
}
