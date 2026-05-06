import 'package:flutter/material.dart';
import 'package:get/get.dart';
class Logger {
  static void showBottomMsg({required String title,required String msg}){
    Get.snackbar(title, msg,
    titleText: SizedBox.shrink(),
    margin:const EdgeInsets.fromLTRB(5, 20, 10, 5),
      backgroundColor: Colors.grey,
        colorText: Colors.white70,
        messageText: Text(msg,style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600),),
      duration: const Duration(seconds: 2),
    );
  }
}