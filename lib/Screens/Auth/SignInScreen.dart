import 'dart:convert';

import 'package:day1/Screens/Api/Api_Handel.dart';
import 'package:day1/Screens/Auth/SignUpScreen.dart';
import 'package:day1/Screens/Home_Screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Components/My_Round_Button.dart';
import '../../Components/My_Snack_Bar.dart';
import '../../Components/My_TextForm_Field.dart';
import '../../Components/_My_small_Container.dart';
import '../../Services/AuthServices.dart';
import '../../Services/SplashCheck.dart';
import 'package:http/http.dart' as http;


class Signinscreen extends StatefulWidget {
  const Signinscreen({super.key});

  @override
  State<Signinscreen> createState() => _SigninscreenState();
}


class _SigninscreenState extends State<Signinscreen> {

  SplashUserCheck Sserivce = SplashUserCheck();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Sserivce.isLogin(context);
    });

  }

  Future loadRememberMe() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('remember_me', is_Checked);
  }

  TextEditingController emailcontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();
  bool is_loading=false;
  bool is_Checked=false;


  AuthentionServices authentionServices=AuthentionServices();

  void signin() async {

    setState(() {
      is_loading=true;
    });


    try
    {
      UserCredential usercredit= await authentionServices.signinWithEmailPassword(
        emailcontroller.text.toString(),
        passwordcontroller.text.toString(),
      );

      await loadRememberMe();

      setState(() {
        is_loading=false;
      });

      MySnackBar().ShowSnackbarSuccess(context, "Welcome ${usercredit.user!.email}");

      await Future.delayed(Duration(seconds: 2));
      Navigator.push(
          context,
          MaterialPageRoute(builder: (context)=>HomeScreen())
      );


    }
    catch(e)
    {
      setState(() {
        is_loading=false;
      });

      MySnackBar().ShowSnackbarError(context, e.toString());


    }

  }


  void apilogin()async
  {

    setState(() {
      is_loading=true;
    });

    try
    {

      final response= await http.post(Uri.parse("https://reqres.in/api/login"),
          body: {
            "email":emailcontroller.text.toString(),
            "password": passwordcontroller.text.toString(),
          },
          headers: {
            "x-api-key":"reqres-free-v1"
          }
      );

      if(response.statusCode==200)
      {
        var data =jsonDecode(response.body);
        MySnackBar().ShowSnackbarSuccess(context, "Account login !"+ "token :"+data["token"].toString());

      }
      else
      {
        MySnackBar().ShowSnackbarError(context, "Error");

      }

      setState(() {
        is_loading=false;
      });

      await Future.delayed(Duration(seconds: 2));
      Navigator.push(
          context,
          MaterialPageRoute(builder: (context)=>ApiHandel())
      );




    }

    catch(e)
    {
      MySnackBar().ShowSnackbarError(context, e.toString());
      setState(() {
        is_loading=false;
      });

    }




  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:  SingleChildScrollView(
        child: Column(
          children: [
            topPoint(context,1),
            SizedBox(height: 15,),
            Text("Welcome Back ! ",
              style: TextStyle(color: Color(0xff1A237E),fontSize: 25,fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 20,),
            MyTextformField(
                PreIcon: Icons.mail,
                hintText: "Email",
                Controller: emailcontroller
            ),
            MyTextformField(
              PreIcon: Icons.lock,
              hintText: "Password",
              Controller: passwordcontroller,
              obscure: true,
            ),
            SizedBox(height: 5,),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox(
                    value: is_Checked,
                    onChanged: (bool ? value)
                    {
                      setState(() {
                        is_Checked=value!;
                      });
                    }
                ),
                Text("Remember Password",
                  style: TextStyle(color: Color(0xff1A237E)),
                ),
                SizedBox(width: 30,),
                Text("Forget Password?",
                  style: TextStyle(color: Colors.red),
                )
              ],
            ),
            SizedBox(height: 20,),
            MyRoundButton(
                text: "Sign In",
                ontap: apilogin,
                isloading: is_loading
            ),
            SizedBox(height: 13,),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    indent: 30,
                    endIndent: 10,
                    height: 24,
                    color: Color(0xff1A237E),
                  ),
                ),
                Text("or Sign in with ",
                  style: TextStyle(color: Color(0xff1A237E),fontSize: 18,fontWeight: FontWeight.w500),
                ),
                Expanded(
                  child: Divider(
                    indent: 10,
                    endIndent: 30,
                    height: 24,
                    color: Color(0xff1A237E),
                  ),
                ),
              ],
            ),
            SizedBox(height: 19,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MySmallContainer(
                    myimagepath: "assets/Googlelogo.png",
                    color_id: 0,
                    Name: "Google"
                ),
                MySmallContainer(
                    myimagepath: "assets/facebook.png",
                    color_id: 1,
                    Name: "Facebook"
                ),


              ],
            ),

            SizedBox(height: 60,),
            bottom()



          ],

        ),
      ),


    );
  }
}

Widget topPoint(BuildContext context,int underline)
{
  return Stack(
    children: [
      Container(
        height: 200,
        width: 360,
        decoration: BoxDecoration(
            color: Color(0xff1A237E),
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40)

            )
        ),
      ),
      Positioned(
        top: 30,
        left: 10,
        child: IconButton(
            onPressed: (){
              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context)=>Signupscreen())
              );
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 25,


            )
        ),
      ),
      Positioned(
        top: 155,
        left: 88,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextButton(
                onPressed: (){
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context)=>Signupscreen())
                  );
                },
                child: Text("Sign Up",
                  style: TextStyle(color: Colors.white,fontSize: 19,
                      decoration: underline==0 ? TextDecoration.underline :null,
                      decorationColor: Colors.white,
                      decorationThickness: 0.9
                  ),
                )
            ),
            SizedBox(width: 15,),
            TextButton(
                onPressed: (){
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context)=>Signinscreen())
                  );
                },
                child: Text("Sign In",
                  style: TextStyle(color: Colors.white,fontSize: 19,
                      decoration: underline==1 ? TextDecoration.underline :null,
                      decorationColor: Colors.white,
                      decorationThickness: 0.9
                  ),
                )
            )
          ],
        ),
      )

    ],
  );
}

Widget bottom()
{
  return  Container(
    height: 80,
    width: 360,
    decoration: BoxDecoration(
        color: Color(0xff1A237E),
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40)

        )
    ),
  );
}
