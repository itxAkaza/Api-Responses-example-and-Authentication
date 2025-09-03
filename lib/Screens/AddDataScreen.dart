import 'package:day1/Components/My_Round_Button.dart';
import 'package:day1/Components/My_Snack_Bar.dart';
import 'package:day1/Services/UserDataServices.dart';
import 'package:day1/Services/Utiles.dart';
import 'package:flutter/material.dart';

class Adddatascreen extends StatefulWidget {
  const Adddatascreen({super.key});

  @override
  State<Adddatascreen> createState() => _AdddatascreenState();
}

class _AdddatascreenState extends State<Adddatascreen> {

  final addcontroller =TextEditingController();
  bool is_loading=false;
  UserDataService userServices=UserDataService();


  void saveData()async
  {
    setState(() {
      is_loading = true;
    });

    if (addcontroller.text.trim().isEmpty) {
      MySnackBar().ShowSnackbarError(context, "Please enter a title");
      return;
    }

    try {
      await userServices.AddData(addcontroller.text.toString());
      Utils().toastMessegessuccess("Task Added!");
      addcontroller.clear();
      setState(() {
        is_loading=false;
      });
    }

    catch (e) {
      MySnackBar().ShowSnackbarError(context, "Error while adding data");
      setState(() {
        is_loading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Data",style: TextStyle(color: Colors.white60),),
        centerTitle: true,
        iconTheme: IconThemeData(
          color: Colors.white60, // Change icon color to white
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF142A4A), Color(0xFF1E3A5F)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ),

      body: Column(
        children: [

          AddTextField(addcontroller),
          MyRoundButton(
              text: "Add",
              ontap: saveData,
              isloading: is_loading
          )




        ],
      ),



    );
  }
}

Widget AddTextField(addcontroller)
{
  return Padding(
    padding: const EdgeInsets.only(left: 20,top: 3,bottom: 6,right: 10),
    child: Card(
      elevation: 9,
      color:Colors.transparent,
      child: TextFormField(
        controller: addcontroller,
        maxLines: 5,
        decoration: InputDecoration(
            hintText: "Add Text",
            hintStyle:TextStyle(
              color: Colors.grey,
              fontFamily: "Poppins",
            ) ,


            //when not foucus
            enabledBorder: OutlineInputBorder(
                borderSide:const BorderSide(
                    color: Colors.black12,
                    width: 2
                ),
                borderRadius: BorderRadius.circular(19)

            ),

            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: Colors.black12,
                    width: 2
                ),
                borderRadius: BorderRadius.circular(19)
            ),
            fillColor: Colors.white,
            filled: true

        ),
        style: TextStyle(
          color: Colors.grey,
          fontFamily: "Poppins",
        ),


      ),
    ),
  );
}
