import 'dart:convert';

import 'package:http/http.dart';
import 'package:practice_apps/constants/constants.dart';
import 'package:practice_apps/model/weather_model.dart';

class API_Service{


  Future<WeatherModel> getWeatherData(String searchText)async{


    String url = "$base_url&q=$searchText&days=7";

    try{

      Response response = await get(Uri.parse(url));

      if(response.statusCode == 200){

        Map<String,dynamic> json = jsonDecode(response.body);

        WeatherModel weather_model = WeatherModel.fromJson(json);

        return weather_model;

      }else{

        throw("Data not found");
      }
      
      
    }catch(e){

      print(e.toString());
      
      throw e.toString();
    }


  }






}