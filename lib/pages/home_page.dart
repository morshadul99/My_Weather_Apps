import 'package:flutter/material.dart';
import 'package:flutter_weather_bg_null_safety/flutter_weather_bg.dart';
import 'package:practice_apps/model/weather_model.dart';
import 'package:practice_apps/pages/ui/forcast_day_weather.dart';
import 'package:practice_apps/pages/ui/hours_weather.dart';
import 'package:practice_apps/pages/ui/todays_weather.dart';
import 'package:practice_apps/services/api_service.dart';
import 'package:practice_apps/ui_helper/colors.dart';
import 'package:practice_apps/ui_helper/utils_text.dart';


class home_page extends StatefulWidget {
  const home_page({super.key});

  @override
  State<home_page> createState() => _home_pageState();
}

API_Service api_service = API_Service();



class _home_pageState extends State<home_page> {


  final _searchTextController = TextEditingController();


  String searchText = "auto:ip";

  _showSearchTextDialouge(BuildContext context )async{

    return showDialog(context: context, builder: (context){

      return AlertDialog(
        backgroundColor: primary_color,
        title: Text("Search Locations:-",style: TextStyle(color: Colors.white),),

        content: TextField(

          controller: _searchTextController,

          decoration: InputDecoration(


            hintText: "city,zip,lat,lang",
            hintStyle: TextStyle(color: Colors.black54),

            fillColor: Colors.white,
            filled: true,

          ),
        ),
        
        actions: [
          
          ElevatedButton(onPressed: (){

            Navigator.pop(context);

          },

              child: Text("cancel",style: TextStyle(color: primary_color),
              ),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
          ),
          ElevatedButton(onPressed: (){
            
            if(_searchTextController.text.isEmpty){

              return;
            }
            
            Navigator.pop(context,_searchTextController.text);
          },
              child: Text("ok",style: TextStyle(color: primary_color),
              ),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
          ),

        ],


      );

    });


  }




  @override
  Widget build(BuildContext context) {


    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;



    return Scaffold(

    resizeToAvoidBottomInset: false,
    backgroundColor: primary_color,
    
    appBar: AppBar(

      backgroundColor: primary_color,
      centerTitle: true,

      title: Text("My Weather App",style: TextStyle(color: Colors.white),),
      actions: [
        
        IconButton(onPressed: ()async{

          _searchTextController.clear();

          String location =  await _showSearchTextDialouge(context);
          

          setState(() {

            searchText = location;

          });

        },
            icon:Icon(Icons.search,color: Colors.white,),
        ),
        
        IconButton(onPressed: (){

          setState(() {

            searchText = "auto:ip";

          });

        },
            icon: Icon(Icons.my_location,color: Colors.white,)
        ),

      const  SizedBox(width: 12,)
      ],
    
    ),

    body: SafeArea(child: FutureBuilder(
        builder: (context,snapshot){


          if(snapshot.hasData){

            WeatherModel? weatherModel = snapshot.data;



            return Container(
              width: double.infinity,

              child: Column(

                children: [
                  todays_weather(

                    weatherModel: weatherModel,
                  ),

                  const SizedBox(height: 12,),

                  Text("Next 24 Hours Weather",style: h1_text(text_color: Colors.white,font_size: 20,font_weight: FontWeight.w700),),

                  SizedBox(height: 12,),

                  SizedBox(

                    height: height*0.2,
                    child: ListView.builder(

                      scrollDirection: Axis.horizontal,
                      itemCount: weatherModel?.forecast?.forecastday[0].hour?.length,
                        shrinkWrap: true,
                        itemBuilder: (context,index){

                        var data = weatherModel?.forecast?.forecastday?[0].hour[index];

                          return hours_weather(
                            weatherModel: weatherModel,
                            hour: data,

                          );
                        }


                    ),
                  ),
                  
                   const SizedBox(height: 16,),
                  
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16,),
                    child: MaterialButton(

                      onPressed: (){


                        Navigator.of(context).push(MaterialPageRoute(builder: (context)=>forecast_day_weather(

                          weatherModel: weatherModel,
                        )));
                      },
                      color: button_color,
                      minWidth: double.infinity,
                      height: 50,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Next 7 days Weather ",style: h1_text(text_color: Colors.white,font_weight: FontWeight.w500,font_size: 16),),
                        
                       const Icon(Icons.arrow_forward,color: Colors.white,weight:400,)
                      
                      ],
                    ),
                    ),
                  )


                ],
              ),
            );

            // body part end now



          }if(snapshot.hasError){

            return Center(child: Text("Error has occured",style: TextStyle(color: Colors.white),),);

          }return Center(
            child: CircularProgressIndicator(),
          );


        },
      future: api_service.getWeatherData(searchText),
    ),
    ),


  );
  }
}
