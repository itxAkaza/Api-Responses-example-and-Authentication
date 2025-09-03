import 'package:flutter/material.dart';

class MySmallContainer extends StatelessWidget {
  final String myimagepath;
  final String Name;
  final int color_id;

  const MySmallContainer({super.key,
    required this.myimagepath,
    required this.color_id,
    required this.Name

  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7,vertical: 2),
      child: Container(
        height: 40,
        width: 120,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
            color: color_id==0 ?Colors.white :Color(0xff1E2A5F),

            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  spreadRadius: 2,
                  blurRadius: 15,
                  offset: Offset(0,5)
              ),
              BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 7,
                  offset: Offset(-3,3)
              ),
              BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  spreadRadius: 1,
                  blurRadius: 7,
                  offset: Offset(3,3)
              ),


            ]


        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image(
              image: AssetImage(myimagepath),
            ),
            SizedBox(width: 5,),
            Text(Name,
            style: TextStyle(color: color_id==0 ? Color(0xff1A237E) : Colors.white,fontWeight: FontWeight.bold),
            )
          ],
        ),

      ),
    );
  }
}
