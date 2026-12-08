import 'package:get/get.dart';
import 'package:np/views/login_view.dart';
import 'package:np/views/onboarding_view.dart';
import 'package:np/views/signUp.dart';
import '../views/Otp_signIn.dart';
import '../views/main_view.dart';
import '../views/celeb_view.dart';
List<GetPage> routes=[
  //by using the name we can call the pages
  GetPage(name: MainView.routeName, page:()=>const MainView()),
  GetPage(name:CelebView.routeName,page:()=>const CelebView()),
  GetPage(name:OnboardingView.routeName,page:()=>const OnboardingView()),
  GetPage(name:login_view.routeName,page: ()=>const login_view()),
  GetPage(name: signIn_view.routeName, page: ()=>const signIn_view()),

  GetPage(name: OtpSignin.routeName, page: ()=>const OtpSignin()),
];