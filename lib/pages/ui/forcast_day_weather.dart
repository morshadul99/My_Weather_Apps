import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:practice_apps/model/weather_model.dart';
import 'package:practice_apps/ui_helper/colors.dart';

class forecast_day_weather extends StatelessWidget {

  final WeatherModel? weatherModel;
  const forecast_day_weather({super.key,this.weatherModel});

  @override
  Widget build(BuildContext context) {

    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;



    return Scaffold(

      backgroundColor: primary_color,

      appBar: AppBar(

        toolbarHeight: 70,
        backgroundColor: primary_color,
        title: Text("Next 7 days weather bellow",style: TextStyle(color: Colors.white),),
        leading: IconButton(onPressed: (){

          Navigator.pop(context);

        }, icon: Icon(Icons.arrow_back,color: Colors.white,)),
      ),
      
      body: ListView.builder(

        itemCount: weatherModel?.forecast?.forecastday.length,
          itemBuilder: (context,index){


            ForecastDay? forecastDay = weatherModel?.forecast?.forecastday[index];
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 20),
              child: Container(

                height: height*0.1,

                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Row(

                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    
                    Expanded(child: Row(
                      children: [

                        Image.network("https:${forecastDay?.day?.condition?.icon}"),

                        Text(DateFormat("EEE,MMM d").format(DateTime.parse(forecastDay!.date.toString())
                        ),style: TextStyle(color: Colors.white,fontWeight: FontWeight.w600,fontSize: 16),
                        )
                      ],
                    )),

                    Expanded(child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        
                        Text("^${(forecastDay?.day?.maxtempC??"" as double ).round()}°/${(forecastDay?.day?.mintempC??" " as double).round()}°",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.w700),),
                        Text(forecastDay?.day?.condition?.text??" ",style: TextStyle(color: Colors.white,fontWeight: FontWeight.w400,fontSize: 12),),
                      ],
                    ))






                  ],
                ),

              ),
            );

          }

      ),

    );
  }
}
