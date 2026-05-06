import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget{
  static const String routeName="/homeScreen";
  const HomeScreen({super.key});
  State<HomeScreen> createState()=>_HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:
      AppBar(
        backgroundColor: Color(0XFF006A58),
        title: Text("XeroXify"),),
      body: Center(child: Text("Testing purpose screen")),
    );
  }
}