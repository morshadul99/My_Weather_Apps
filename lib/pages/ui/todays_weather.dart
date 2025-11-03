import 'package:flutter/material.dart';
import 'package:flutter_weather_bg_null_safety/bg/weather_bg.dart';
import 'package:flutter_weather_bg_null_safety/flutter_weather_bg.dart';
import 'package:intl/intl.dart';
import 'package:practice_apps/model/weather_model.dart';
import 'package:practice_apps/ui_helper/utils_text.dart';

class todays_weather extends StatelessWidget {

  final WeatherModel? weatherModel;

  const todays_weather({super.key,this.weatherModel});



  // weather type
  WeatherType getWeatherType(Current? current) {
    final text = current?.condition?.text?.toLowerCase() ?? "";

    final isDay = current?.isDay == 1;

    if (isDay) {
      if (text.contains("sunny") || text.contains("clear")) return WeatherType.sunny;
      if (text.contains("partly")) return WeatherType.cloudy;
      if (text.contains("cloudy")) return WeatherType.overcast;
      if (text.contains("overcast")) return WeatherType.overcast;
      if (text.contains("mist")) return WeatherType.foggy;
      if (text.contains("drizzle") || text.contains("patchy rain")) return WeatherType.lightRainy;
      if (text.contains("light rain")) return WeatherType.lightRainy;
      if (text.contains("moderate rain")) return WeatherType.middleRainy;
      if (text.contains("heavy rain")) return WeatherType.heavyRainy;
      if (text.contains("Moderate or heavy")) return WeatherType.thunder;

    } else {
      if (text.contains("sunny") || text.contains("clear")) return WeatherType.sunnyNight;
      if (text.contains("partly")) return WeatherType.cloudyNight;
      if (text.contains("cloudy")) return WeatherType.overcast;
      if (text.contains("overcast")) return WeatherType.overcast;
      if (text.contains("mist")) return WeatherType.foggy;
      if (text.contains("drizzle") || text.contains("patchy rain")) return WeatherType.lightRainy;
      if (text.contains("light rain")) return WeatherType.lightRainy;
      if (text.contains("moderate rain")) return WeatherType.middleRainy;
      if (text.contains("heavy rain")) return WeatherType.heavyRainy;
    }

    return WeatherType.sunny;
  }

  @override
  Widget build(BuildContext context) {

    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;


    return Stack(

      children: [

        WeatherBg(
            weatherType: getWeatherType(weatherModel?.current),
            width: MediaQuery.of(context).size.width,
            height:height*0.48),

        SizedBox(

          width: double.infinity,
          height: height*0.48,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [

              Container(

                padding: EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(13),
                ),

                child: Column(

                  children: [


                    Text(weatherModel?.location?.name??"",style: TextStyle(color: Colors.white,fontSize: 25,fontWeight: FontWeight.bold),),

                    Text(

                      DateFormat.yMMMMEEEEd().format(DateTime.parse(weatherModel?.current?.lastUpdated??"")),

                      style: h1_text(text_color: Colors.white,font_weight: FontWeight.w600,font_size: 20),
                    ),
                    
                    
                    
                  ],
                ),
              ),
              
              
              Row(

                children: [


                  Padding(
                    padding: EdgeInsets.only(left: 16),
                    child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(

                        color: Colors.white10,
                        shape: BoxShape.circle
                      ),
                        child: Image(image: NetworkImage("https:${weatherModel?.current?.condition?.icon??""}"))

                    ),
                  ),


                const  Spacer(),
                  Column(
                    children: [
                      Row(
                      
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                      
                        children: [
                      
                          Text("${weatherModel?.current?.tempC.toStringAsFixed(0)??""}°",style: h1_text(text_color: Colors.pink,font_weight: FontWeight.bold,font_size: 80)),

                      
                        ],
                      ),
                      
                      Text(weatherModel?.current?.condition?.text.split(" ").take(3).join(" ")??"",style: h1_text(text_color: Colors.white,font_size: 16,font_weight: FontWeight.w400),),
                      
                    ],
                  ),

                  const SizedBox(width: 10,),

                ],
              ),

              SizedBox(height: 10,),
              
              
              Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
                child: Container(

                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(

                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child:  Column(

                    children: [
                      Row(

                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [

                          Column(

                            children: [

                              Text("Feels Like",style: h1_text(text_color: Colors.white,font_weight: FontWeight.w400,font_size: 15),),


                              Text("${weatherModel?.current?.feelsLike.round().toString()??""}°",style: h1_text(text_color: Colors.white,font_weight: FontWeight.w400,font_size: 15),),


                            ],
                          ),

                          Column(

                            children: [

                              Text("Wind",style: h1_text(text_color: Colors.white,font_weight: FontWeight.w400,font_size: 15),),

                              Text("${weatherModel?.current?.windKph.round().toString()??""} kph",style: h1_text(text_color: Colors.white,font_weight: FontWeight.w400,font_size: 15),),


                            ],
                          ),



                        ],
                      ),

                      SizedBox(height: 8),
                      Row(

                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [

                          Column(

                            children: [

                              Text("Humidity",style: h1_text(text_color: Colors.white,font_weight: FontWeight.w400,font_size: 15),),


                              Text("${weatherModel?.current?.humidity.round().toString()??""}%",style: h1_text(text_color: Colors.white,font_weight: FontWeight.w400,font_size: 15),),


                            ],
                          ),
                          Column(

                            children: [

                              Text("Visibility",style: h1_text(text_color: Colors.white,font_weight: FontWeight.w400,font_size: 15),),

                              Text("${weatherModel?.current?.visiblity.round().toString()??""} km",style: h1_text(text_color: Colors.white,font_weight: FontWeight.w400,font_size: 15),),


                            ],
                          ),



                        ],
                      ),

                    ],
                  )
                  ,

                ),
              ),




            ],
          ),
        )




      ],
    );
  }
}
