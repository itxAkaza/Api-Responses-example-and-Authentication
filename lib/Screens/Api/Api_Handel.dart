import 'dart:convert';

import 'package:day1/Screens/Api/Api_Handel_Complex.dart';
import 'package:day1/Services/Utiles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../Model/ApiModel.dart';
import 'package:http/http.dart' as http;
import 'package:cupertino_icons/cupertino_icons.dart';

class ApiHandel extends StatefulWidget {
  const ApiHandel({super.key});

  @override
  State<ApiHandel> createState() => _ApiHandelState();
}

class _ApiHandelState extends State<ApiHandel> {

  List<ApiModel> mydata=[];

  Future<List<ApiModel>> getApiData()async
  {

    try
    {
      // final response= await http.get(Uri.parse("https://jsonplaceholder.typicode.com/posts"));

      final response = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/posts"),
        headers: {
          'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36',
          'Accept': 'application/json',
          'Referer': 'https://example.com', // Mimics browser referral
          'Content-Type': 'application/json; charset=UTF-8', // Ensures JSON context
        },
      );
      print('Status Code: ${response.statusCode}'); // Debug status code
      print('Response Body: ${response.body}'); // Debug response body

      if (response.body == null || response.body.isEmpty) {
        throw Exception('Empty response body');
      }

      var data=jsonDecode(response.body) ;


      if(response.statusCode==200)
      {
        mydata.clear();
        for(Map i in data)
        {
          mydata.add(ApiModel.fromJson(i as Map<String,dynamic>));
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
      print(e.toString());
      return mydata;
    }



  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:AppBar(
          title:Text("Api Response",style: TextStyle(color: Colors.white),),
          automaticallyImplyLeading: false,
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
                future: getApiData(),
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
                        itemCount: mydata.length,
                          itemBuilder: (context,index){
            
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                            child: Card(
                              elevation: 5,

                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("ID",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.red),),
                                    Text(mydata[index].id.toString()),
                                    Text("Title",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.red),),
                                    Text(mydata[index].title.toString()),
                                    Text("Description",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.red),),
                                    Text(mydata[index].body.toString()),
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
                MaterialPageRoute(builder: (context) => ApiHandelComplex()));
          },

          child: Icon(Icons.add),

        )

    );
  }
}
