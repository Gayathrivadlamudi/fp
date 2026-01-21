import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/SessionManager.dart';
import '../utils/constants.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../views/celeb_view.dart';
import 'mainDrawer_view.dart';
class MainView extends StatefulWidget{
  static const String routeName='/mainview';
  const MainView({super.key});
  @override
State<MainView>createState()=> _MainViewState();
}
class _MainViewState extends State<MainView>{
@override
Widget build(BuildContext context){
  //we only use skeletonizer when we load data otherwise we keep it as
  return Skeletonizer(
    enabled: false,
      child:Container(
        color:  Color(0XFFb44b50 ),// actually the whole color should be applied to screen but it is not because
                                  // scaffold is the body region except appbar and above and default color for scaffold is white
                                  // so it overrides the red color
    child: SafeArea(
        child: Scaffold(
          drawer: const MainDrawer(),
          appBar: AppBar(
        toolbarHeight: 77,
        title: Text(" "+SessionManager.getString(Constants.pref_schoolName),style: TextStyle(fontFamily: 'SuperNaive',fontSize: 32),),
        actions:[
              Padding(padding: EdgeInsets.only(right: 14),
                child:  IconButton(onPressed: (){
                  print("language seletion");
                }, icon: Image.asset(Constants.ImagePath+"transal.png",
                )),)

        ],
        //flexibleSpace it is the area behind appbar title,icons,background
        flexibleSpace: Container(
          //height: 194, flexiablespace will not increase the height og appBar to increase we use toolbarheight
          decoration: BoxDecoration(
            color: Color(0XFFb44b50),
          ),
        )
    ),
            body:Container(
              color: Colors.white,
              child: Column(
                children: [
                  Padding(padding: EdgeInsets.only(top: 41,left:23,right: 23),
                  child:Column(
                    children: [
                      InkWell(
                        onTap: (){
                              Get.toNamed(CelebView.routeName);
                        },
                        child:  Container(
                          height: 200,
                          width: Get.width,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(23)),
                              border: Border.all(
                                  color: Colors.black,
                                  width: 1.4
                              )
                          ),
                          child: Row(
                            children: [
                              Image.asset(Constants.ImagePath+"celebImg.png",height: 140,width: 140,),
                              SizedBox(width: 14,),
                              Text("Compare With CELEB",style: TextStyle(fontSize: 18,fontFamily: 'Bric'),)
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 14,),
                      Container(
                        height: 200,
                        width: Get.width,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(23)),
                            border: Border.all(
                                color: Colors.black,
                                width: 1.4
                            )
                        ),
                        child: Row(
                          children: [
                            Image.asset(Constants.ImagePath+"ageIdeImg.png",height: 140,width: 140,),
                            SizedBox(width: 14,),
                            Text("Compare Your AGE",style: TextStyle(fontSize: 18,fontFamily: 'Bric'),)
                          ],
                        ),
                      ),
                      SizedBox(height: 14,),
                      Container(
                        height: 200,
                        width: Get.width,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(23)),
                            border: Border.all(
                                color: Colors.black,
                                width: 1.4
                            )
                        ),
                        child: Row(
                          children: [
                            Image.asset(Constants.ImagePath+"selfIdenImg.png",height: 140,width: 140,),
                            SizedBox(width: 14,),
                            Text("Find YOURSELF",style: TextStyle(fontSize: 18,fontFamily: 'Bric'),)
                          ],
                        ),
                      )
                    ],
                  )


                  ),
                ],
              ),
            )

        )
        )
    ),
  );


}

}