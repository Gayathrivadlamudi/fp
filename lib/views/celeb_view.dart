import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dotted_border/dotted_border.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../utils/SessionManager.dart';
import '../utils/constants.dart';
//the info about this class is present in celebview
class CelebView extends StatefulWidget{
    static const String routeName="/celebview";
    const CelebView({super.key});
    @override
  State<CelebView> createState()=>_CelebViewState();
}
class _CelebViewState extends State<CelebView>{
  File? selectedImg;
  //to use image picker to get photos from gallery or click image from camera
  final ImagePicker _picker=ImagePicker();
  Future<void> pickImage(ImageSource source) async{
    final XFile? image=await _picker.pickImage(source: source); //this returns XFile which contains image path,name ,size
    if(image!=null){
      setState(() {
        selectedImg=File(image.path);
      });
      Get.back();//
    }
  }
    void showPickOptions(){
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(14),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.camera_alt),
              title: Text("Camera"),
              onTap: ()=>{pickImage(ImageSource.camera)},
            ),
            ListTile(
              leading: Icon(Icons.photo),
              title: Text("Gallery"),
              onTap: ()=>{pickImage(ImageSource.gallery)},
            ),
      ListTile(
        leading: const Icon(Icons.close),
        title: const Text("Cancel"),
        onTap: () => Get.back(),)
          ],
        ),
      ),
    );
    }

@override
  Widget build(BuildContext context){
  return Scaffold(
    backgroundColor: Colors.white,
    appBar: AppBar(
      backgroundColor: Color(0XFFb44b50 ),
      foregroundColor: Color(0XFFFFFFFF),
      toolbarHeight: 77,
      title:Center(child:  Text("Compare With CELEB", style: TextStyle(fontFamily: "Bric",fontSize: 23),),)
    ),
    body: Padding(padding: EdgeInsets.all(23),
    child: Column(

      children: [
      DottedBorder(
          color: Colors.grey,
          strokeWidth: 2,
          dashPattern: [8,4],//8 is for dashed line length,4 is for gap
          borderType: BorderType.RRect,
          child:
              InkWell(
                onTap: (){
                  showPickOptions();
                },
                child:  Container(
                  height: 200,
                  width: Get.width,
                  child: Column(
                    children: [
                      Expanded(child:  
                      Image.asset(Constants.ImagePath+"uploadImg.png",
                      fit: BoxFit.contain,),
                      ),
                      SizedBox(height: 14,),
                      Text("Upload Image",style: TextStyle(fontSize: 23,fontFamily: 'Bric',color: Colors.grey),)
                    ],
                  ),
                ),
              )
        ),
      ],
    ),
    )

  );
}
}