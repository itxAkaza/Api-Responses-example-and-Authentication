import 'dart:convert';

import 'package:day1/Model/ApiModelVeryComp.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../Services/Utiles.dart';
import '../Auth/SignInScreen.dart';

class ApiHandelVerycompjson extends StatefulWidget {
  const ApiHandelVerycompjson({super.key});

  @override
  State<ApiHandelVerycompjson> createState() => _ApiHandelVerycompjsonState();
}

class _ApiHandelVerycompjsonState extends State<ApiHandelVerycompjson> {
  
  
  Future<ApiModelVeryComp> getcompapidata()async
  {
    final response = await http.get(Uri.parse("https://webhook.site/ddc4f95a-fac6-4387-8ead-122ae74d6bb3"));
    var data=jsonDecode(response.body);
    try
    {
      if(response.statusCode==200)
      {
        return ApiModelVeryComp.fromJson(data);
      }

      else
      {
        throw Exception('Failed to load data: ${response.statusCode}');
      }

    }
    catch(e)
    {
      Utils().toastMesseges(e.toString());
      return ApiModelVeryComp();
    }





    
  }

  
  
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:Text("Api Response Very Complex",style: TextStyle(color: Colors.white),),

        centerTitle: true,
        iconTheme: IconThemeData(
            color: Colors.white
        ),
        backgroundColor: Colors.blueAccent,

      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<ApiModelVeryComp>(
                future: getcompapidata(),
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

                  if (!snapshot.hasData || snapshot.data!.data!.isEmpty) {
                    return const Center(child: Text('Nothing to display'));
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text("Outer main Obj=>message",style: TextStyle(color: Colors.redAccent),),
                      Text(snapshot.data!.message.toString()),
                      Text("Outer main Obj =>data/list",style: TextStyle(color: Colors.redAccent),),
                      Expanded(
                        child: ListView.builder(// data list has 3 objects. it access from index
                            itemCount: snapshot.data!.data!.length,
                            itemBuilder: (context,index){
                              return Padding(
                                padding: const EdgeInsets.all(6),
                                child: Column(
                                  children: [

                                    ListTile(
                                      title:Text("Obj/data->list/1 obj/title"+"   "+snapshot.data!.data![index].title.toString()),
                                      subtitle:Text("Obj/data->list/1 obj/shop/name"+"   "+snapshot.data!.data![index].shop!.name.toString()),

                                      leading:CircleAvatar(
                                        backgroundImage:NetworkImage(snapshot.data!.data![index].shop!.image.toString())
                                      )

                                    ),
                                    //images list field
                                    Text("Obj/data->list/(1/3) obj/images->list/(3) objecty/url"),
                                    Container(
                                      height: MediaQuery.of(context).size.height * .3,
                                      width: MediaQuery.of(context).size.height * 1,
                                      child: ListView.builder(//data list has field images. which is also a list. so to access its object we use postion
                                          scrollDirection:Axis.horizontal,
                                          itemCount: snapshot.data!.data![index].images!.length,
                                          itemBuilder: (context,position)
                                              {
                                                return Padding(
                                                  padding: const EdgeInsets.all(4),
                                                  child: Container(
                                                    height: MediaQuery.of(context).size.height * .25,
                                                    width: MediaQuery.of(context).size.height * .5,
                                                    decoration: BoxDecoration(
                                                      image: DecorationImage(
                                                          image: NetworkImage(snapshot.data!.data![index].images![position].url.toString())
                                                      )
                                                    ),
                                                  ),
                                                );

                                              }
                                      ),

                                    )

                                  ],
                                ),
                              );

                            }
                        ),
                      ),
                      
                    ],
                  );
                }



            ),
          ),
          
        ],
      ),

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => Signinscreen()));
          },

          child: Icon(Icons.add),

        )

    );
  }
}
