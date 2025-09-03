

import 'dart:async';

import 'package:day1/Screens/Home_Screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class SplashUserCheck
{

  void isLogin(BuildContext context)
  {
    final auth =FirebaseAuth.instance;
    final user=auth.currentUser;

    if(user!=null)
    {
      Navigator.push(context ,MaterialPageRoute(builder: (context)=>HomeScreen()));

    }


  }


}