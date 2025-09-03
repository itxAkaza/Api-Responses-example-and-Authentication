import 'dart:convert';

import 'package:day1/Screens/Api/Api_Handel_VeryCompJson.dart';
import 'package:day1/Services/Utiles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../Model/ApiModelComp.dart';
import 'package:http/http.dart' as http;

class ApiHandelComplex extends StatefulWidget {
  const ApiHandelComplex({super.key});

  @override
  State<ApiHandelComplex> createState() => _ApiHandelComplexState();
}

class _ApiHandelComplexState extends State<ApiHandelComplex> {


  List<ApiModelComp> mydata=[];

  Future<List<ApiModelComp>> getUserData()async
  {
    
    final response=await http.get(Uri.parse("https://jsonplaceholder.typicode.com/users"),
      headers: {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
        'Accept': 'application/json',
        'Referer': 'https://example.com', // Mimics browser referral
        'Content-Type': 'application/json; charset=UTF-8', // Ensures JSON context
      },
    );

    var data=jsonDecode(response.body);


    try
    {
      if(response.statusCode==200)
      {
        for(Map i in data)
        {
          mydata.add(ApiModelComp.fromJson(i as Map<String,dynamic>));
        }

        return mydata;
      }
      else
        {
          throw Exception('Failed to load data: ${response.statusCode}');
        }

    }
    catch(e)
    {
      Utils().toastMesseges(e.toString());
      return mydata;
    }



    

  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:Text("Api Response Complex",style: TextStyle(color: Colors.white),),

        centerTitle: true,
        iconTheme: IconThemeData(
            color: Colors.white
        ),
        backgroundColor: Colors.blueAccent,

      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
                future:getUserData() ,
                builder: (context,snapshot){
                  if(snapshot.connectionState==ConnectionState.waiting)
                  {
                    return Center(child: CupertinoActivityIndicator(
                      radius: 15.0, // Default is 10.0
                    ),);
                  }

                  if(snapshot.hasError)
                  {
                    return Center(child: Text("Error loading files! ${snapshot.error}"));
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('Nothing to display'));
                  }

                  return ListView.builder(
                    itemCount: snapshot.data!.length,// snapshot ma bhi list hi aa rahi ha. jesy mrzi handel kro
                      itemBuilder: (context,index){
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 5),
                        child: Card(
                          elevation: 5,
                          child:Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              children: [
                                ReuseableRow(title: "id", value: snapshot.data![index].id.toString()),
                                ReuseableRow(title: "name", value: snapshot.data![index].name.toString()),
                                ReuseableRow(title: "user name", value: snapshot.data![index].username.toString()),
                                ReuseableRow(title: "address/street", value: snapshot.data![index].address!.street.toString()),
                                ReuseableRow(title: "address/geo/lng", value: snapshot.data![index].address!.geo!.lat.toString()),

                              ],
                            ),
                          ),
                        ),
                      );



                      }
                  );


                }

            ),
          )

        ],

      ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => ApiHandelVerycompjson()));
          },

          child: Icon(Icons.add),

        )
    );
  }
}




class ReuseableRow extends StatelessWidget {
  String title;
  String value;
  
  ReuseableRow({super.key,
  required this.title,
    required this.value
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title,style: TextStyle(color: Colors.redAccent),),
        Spacer(),
        Text(value)
      ],
      
    );
  }
}

