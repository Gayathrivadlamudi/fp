import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pin_input_text_field/pin_input_text_field.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:xeroxify/utils/Validator.dart';
import 'package:xeroxify/widgets/LinkText.dart';
import '../utils/logger.dart';
import '../utils/constants.dart';
import 'homeScreen.dart';
class OtpSignin extends StatefulWidget{
  static const String routeName="/otpsignin";
  const OtpSignin({super.key});
  @override
  State<OtpSignin> createState()=>_OtpSigninState();
}
class _OtpSigninState extends State<OtpSignin>{
  String phone="9014103729";
  final _pformkey=GlobalKey<FormState>();
  final _oformkey=GlobalKey<FormState>();
  TextEditingController phonectrl=TextEditingController();
  TextEditingController otpctrl=TextEditingController();
  bool otpSent=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          Column(
            children: [
              SizedBox(
                height: 80,
                child: Stack(
                  children: [
                    Positioned(
                      top: 32,
                      right: 16,
                      child: GestureDetector(
                        onTap: () {
                          Get.offAllNamed(HomeScreen.routeName);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0XFF0f5e8a),
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: const Text(
                            "Skip login",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              fontFamily: "GothamRounded",
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(
                      minHeight: 120,
                      maxHeight: 220,
                    ),
                    child: Image.asset(
                      Constants.ImagePath + "logo.png",
                      fit: BoxFit.contain,
                      color: const Color(0XFF0f5e8a),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Xeroxify",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      color: Color(0XFF0f5e8a),
                      fontFamily: "GothamRounded",
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "Upload Once, Xerox Instantly",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontFamily: "GothamRounded",
                    ),
                  ),
                ],
              ),
            ],
          ),
          otpSent? Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
              decoration: const BoxDecoration(
                color: Color(0XFF0f5e8a),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Form(
                key: _oformkey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text(
                        "Enter the OTP We Sent",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "9014103729${phonectrl.text}",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                          SizedBox(width: 5),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                otpSent = false;
                                phonectrl.text="";
                              });
                            },
                            child: Icon(Icons.edit, size: 16, color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    PinInputTextField(
                      pinLength: 6,
                      autoFocus: true,
                      controller: otpctrl,
                      keyboardType: TextInputType.phone,
                      cursor: Cursor(color: Colors.white70,width: 1,
                              radius: Radius.circular(1),
                              enabled: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      decoration: BoxLooseDecoration(
                          strokeWidth: 1,
                          gapSpace: 3,
                          textStyle: TextStyle(
                            color: Colors.white,
                            fontSize: 20
                          ),
                          strokeColorBuilder: PinListenColorBuilder(Colors.white70, Colors.white70)),
                      onChanged: (value){
                        if(value.length==6){
                        FocusScope.of(context).unfocus();
                        if("514235"==otpctrl.text){
                          Get.offAllNamed(HomeScreen.routeName);
                        }
                        else{
                          otpctrl.text="";
                          Logger.showBottomMsg(title: "", msg: "Invalid OTP");
                        }
                        }
                      },

                    ),
                    SizedBox(height: 7,),
                    Linktext(text: "By continuing, you agree to our ", linkText: "Terms and Condition & Privacy Policy", url: "https://www.google.com/?zx=1770896380596&no_sw_cr=1"),
                    const SizedBox(height: 32),
                    SizedBox(
                      height: 50,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {

                          setState(() {
                           // otpSent=false;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white70,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              "Verify OTP",
                              style: TextStyle(
                                color: Colors.black87,
                                fontSize: 19,
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward,
                              color: Colors.black87,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            ),
          )
          :Positioned(
            left: 0,
            right: 0,
            bottom: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                decoration: const BoxDecoration(
                  color: Color(0XFF0f5e8a),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Form(
                  key: _pformkey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Let’s get started",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 28),
                      TextFormField(
                        validator:(val)=>Validator.phoneValidate(val!),
                        controller: phonectrl,
                          keyboardType: TextInputType.phone,
                        maxLength: 10,
                        style: const TextStyle(color: Colors.white,fontSize: 14),
                        decoration: InputDecoration(
                          prefixText: "+ 91 ",
                          prefixStyle: TextStyle(color: Colors.white,fontSize: 14),
                          labelText: "Mobile number",
                          floatingLabelBehavior:FloatingLabelBehavior.always,
                          labelStyle: const TextStyle(color: Colors.white70),
                          errorStyle: TextStyle(color: Colors.white),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                            const BorderSide(color: Colors.white70),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                            const BorderSide(color: Colors.white),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                            const BorderSide(color: Colors.white),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(color: Colors.white),
                          ),
                        ),
                      ),

                      SizedBox(height: 7,),
                      Linktext(text: "By continuing, you agree to our ", linkText: "Terms and Condition & Privacy Policy", url: "https://www.google.com/?zx=1770896380596&no_sw_cr=1"),
                      const SizedBox(height: 32),
                      SizedBox(
                        height: 50,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if(_pformkey.currentState!.validate()){
                            Logger.showBottomMsg(title: "", msg: "OTP sent successfully");
                            setState(() {
                              otpSent=true;
                              otpctrl.text="";
                            });
                          }},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white70,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text(
                                "Get OTP",
                                style: TextStyle(
                                  color: Colors.black87,
                                  fontSize: 19,
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward,
                                color: Colors.black87,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

            ),
          ),
        ],
      ),
    );
  }
}

