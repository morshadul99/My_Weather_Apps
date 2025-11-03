import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:practice_apps/model/weather_model.dart';
import 'package:practice_apps/ui_helper/utils_text.dart';

import '../../ui_helper/colors.dart';

class hours_weather extends StatelessWidget {

  final WeatherModel? weatherModel;
  final Hour? hour;
  const hours_weather({super.key,this.weatherModel,this.hour});

  @override
  Widget build(BuildContext context) {

    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;


    return  Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
      child: Container(

        width: width*0.3,

        decoration: BoxDecoration(
          color: Colors.white10,
          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          children: [

            Expanded(
              flex: 8,
              child: Row(
               mainAxisAlignment: MainAxisAlignment.center,
                children: [


                  Text("${(hour?.tempC??" " as double).round()}°",style:h1_text(text_color: Colors.white,font_size: 15,font_weight: FontWeight.w600),),

                ],
              ),
            ),
            
            Expanded(
              flex: 8,
              child: Container(

                padding: EdgeInsets.all(6),
                height: 50,
                decoration: BoxDecoration(

                  shape: BoxShape.circle,
                  color: primary_color,
                ),
                  child: Image(image: NetworkImage("https:${hour?.condition?.icon}"))),
            ),

           const SizedBox(height: 8,),
            Expanded(
              flex: 8,
                child: Text(DateFormat("h:mm a").format(DateTime.parse(hour?.time.toString()??"")),
                  style: h1_text(text_color: Colors.white,font_size: 16,font_weight: FontWeight.w700),
                )

            )

          ],
        ),

      ),
    );
  }
}
