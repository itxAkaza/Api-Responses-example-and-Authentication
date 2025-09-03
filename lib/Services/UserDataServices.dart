

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

class UserDataService
{

  final FirRef = FirebaseFirestore.instance;

  String? get userId {
    print("Current User ID: ${FirebaseAuth.instance.currentUser?.uid}");
    return FirebaseAuth.instance.currentUser?.uid as String;
  }

  Future<void> AddData(String title)async
  {
    String userid=userId.toString();
    String id=DateTime.now().microsecondsSinceEpoch.toString();


    final saveref=FirRef.collection("SavedData").doc(userid).collection("SavedFiles");

    await saveref.doc(id).set(
        {
      "title": title,
          "id":id
    });


  }

 Stream<List<Map<String,dynamic>>> GetUserData()
  {
    String userid=userId.toString();
    final saveref=FirRef.collection("SavedData").doc(userid).collection("SavedFiles");

    return saveref.snapshots().map((snapshot) {

      return snapshot.docs.map((doc) {
        return doc.data() as Map<String, dynamic>;

      }).toList();
    });



  }


  Future<void> delDocument(String id)async
  {

    String userid = userId.toString();
    await FirRef.collection("SavedData").doc(userid).collection("SavedFiles").doc(id).delete();

  }



  Future<void> UpdateDoc(String id,String newtitle)async
  {

    String userid = userId.toString();
    final saveref=FirRef.collection("SavedData").doc(userid).collection("SavedFiles").doc(id);
    
    saveref.update({
      "title": newtitle,
    });

  }







}