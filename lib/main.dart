import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:np/utils/SessionManager.dart';
import 'package:np/utils/constants.dart';
import 'package:np/utils/login_State.dart';
import 'package:np/utils/signInAuth.dart';
import 'package:np/views/main_view.dart';
import 'package:np/views/signUp.dart';
import '../utils/init_routes.dart';
import '../views/login_view.dart';
void main() async{
 intilizingAllData();
  await SessionManager.init();

  runApp(MyAPP());
}
void intilizingAllData()async{
//this all information is in info.txt
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp();//it connects our app to firebase like providing all the services like authentication firestore
}
class MyAPP extends StatelessWidget{
  const MyAPP({super.key});
@override
  Widget build(BuildContext context){
    return GetMaterialApp(
    title:"FaceRecoX",
    initialRoute: '/',
    getPages:routes,
      debugShowCheckedModeBanner: false,
      home:const LoginPage(),
    );
    }
    }
class LoginPage extends StatefulWidget{
const LoginPage({super.key});
    @override
  State<LoginPage> createState()=> _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  @override
  void initState(){
    super.initState();
    Future.delayed(const Duration(seconds: 3)).then((value){
      Get.offAll(() => AuthGate());
      // if(SessionManager.getInt(Constants.pref_loginStatus)==1){
      //   Get.offAllNamed(signIn_view.routeName);
      // }
      // else{
      //   Get.toNamed(signIn_view.routeName);
      // }
    });

  }
  @override
  Widget build(BuildContext context){
    return   Container(
        decoration:  BoxDecoration(
          color:  Colors.grey,
        ),
        child: SafeArea(child:Container(
         color:  Colors.white,
          width: Get.width,
          height: Get.height,
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Image.asset(Constants.ImagePath+'logo1.png',width: Get.width/2,),
                ),
              ),

            ],
          ),)));
  }
}
