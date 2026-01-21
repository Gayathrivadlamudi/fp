import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
class SessionManager{
  //future means the value will come after some time
  //when we write get then it becomes a varaible not a function so we dont call by instance()
  static Future<SharedPreferences> get _instance async =>  await SharedPreferences.getInstance();//this is like storage we use
  static late SharedPreferences _prefInstance; //late means we will asign the value later

  //main method will call this method
    static Future<SharedPreferences> init() async{
    _prefInstance=await _instance;
    return _prefInstance;
}

static Future<bool> setInt(String key,int? value){
      return _prefInstance.setInt(key, value?? 0);
}
static int getInt(String key){
      return _prefInstance.getInt(key)??0;
}

static Future<bool> setString(String key,String value){
      return _prefInstance.setString(key,value?? "null");
}
static String getString(String key){
      return _prefInstance.getString(key)?? "null";
}


}