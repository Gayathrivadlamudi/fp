import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:np/utils/constants.dart';
import 'package:np/views/main_view.dart';
import 'package:get/get.dart';

class OnboardingView extends StatefulWidget{
  static const String routeName="/OnboardingView";
  const OnboardingView({super.key});
  @override
  State<OnboardingView> createState()=>_OnboardingViewState();
}
class _OnboardingViewState extends State<OnboardingView>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text("welcome to FaceRecoX")
      ),
      body:
      Padding(padding: EdgeInsets.only(left: Get.width/4,top: Get.height/4.8),child:
      Column(
        children: [
          Image.asset(Constants.ImagePath+"logo1.png",height: 200,width: 200,fit: BoxFit.contain,),
          SizedBox(height: 23,),
          ElevatedButton(onPressed: (){
            Get.toNamed(MainView.routeName);
          }, child: Text("Next",style: TextStyle(fontFamily: "Bric",fontSize: 14),))
        ],
      ),)

    );
  }

}