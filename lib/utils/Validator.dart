import'dart:core';
class Validator{
  static String? inputvalidate(String str,String type){
    if(str.isEmpty || str==' '){
      return "Please enter $type";
    }
    else  if(str.length<=1){
      return "Please enter valid $type";
    }
    else{
      return null;
    }
  }
  static String? phoneValidate(String str){
    str=str.trim();
    if(str.isEmpty || str==' ' ){
      return "please provide valid phone number";
    }
    else if(str.length!=10){
      return "please provide valid phone number";
    }
    return null;
  }
  static String? emailValidate(String value) {
    value=value.trim();
    if (value.isEmpty) {
      return "Please enter email";
    }

    final emailRegex =
    RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

    if (!emailRegex.hasMatch(value)) {
      return "Please enter valid email address";
    }

    return null;
  }


}