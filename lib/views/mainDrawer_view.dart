import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:np/utils/SessionManager.dart';
import 'package:np/utils/constants.dart';
import 'package:get/get.dart';
import 'package:np/views/login_view.dart';

class MainDrawer extends StatefulWidget{
  const MainDrawer({super.key});
  @override
  State<MainDrawer> createState()=>MainDrawerState();
}
class MainDrawerState extends State<MainDrawer>{
  @override
  Widget build(BuildContext context){
    return Drawer(

      child: ListView(
        children: [
          DrawerHeader(
                decoration: BoxDecoration(
                  color:  Color(0XFFb44b50),
                ),
              child: Container(
            height: 139,
            color: Color(0XFFb44b50),
            child: Row(
              children: [
                Image.asset(Constants.ImagePath+"profile.png",color: Colors.white,
                  height: 50,
                  width: 50,
                fit:BoxFit.contain ,),
                SizedBox(width: 14,),
                Expanded(child: Text("Hi ${SessionManager.getString(Constants.pref_userName)}",
                  overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.white),
                ),
                )

              ],
            ),
          )),
          ListTile(
            leading: Icon(Icons.home,color: Colors.black,),
            title: Text("Home"),
          ),
          ListTile(
            leading: Icon(Icons.settings,color: Colors.black,),
            title: Text("Settings"),
          ),
          ListTile(
            leading: Icon(Icons.logout,color: Colors.black,),
            title: Text("LogOut"),
            onTap: (){
             Get.offAllNamed(login_view.routeName);
            },
          ),

        ],
      ),
    );
  }
}