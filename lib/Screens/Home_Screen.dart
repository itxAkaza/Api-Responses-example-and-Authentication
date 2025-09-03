import "package:day1/Components/My_ShowDataContainer.dart";
import "package:day1/Screens/AddDataScreen.dart";
import "package:day1/Services/UserDataServices.dart";
import "package:day1/Services/Utiles.dart";
import "package:flutter/material.dart";
import "package:icons_plus/icons_plus.dart";

import "../Components/My_Snack_Bar.dart";
import "../Services/AuthServices.dart";
import "Auth/SignInScreen.dart";

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final AuthentionServices authser = AuthentionServices();
  UserDataService userServices = UserDataService();

  void logoutuser() async
  {
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) =>
          AlertDialog(
            backgroundColor: Colors.white.withOpacity(0.8),
            // Light purple for dialog background
            title: const Text(
                'Confirm Logout', style: TextStyle(color: Colors.purple)),
            content: const Text('Are you sure you want to log out?',
                style: TextStyle(color: Colors.black87)),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.cancel, color: Colors.purple, size: 16),
                    SizedBox(width: 4),
                    Text('Cancel', style: TextStyle(color: Colors.purple)),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.logout, color: Colors.red, size: 16),
                    SizedBox(width: 4),
                    Text('Logout', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
          ),
    );

    if (confirm == true) {
      try {
        await authser.SignOut();

        Utils().toastMessegessuccess("Logging Out");

        Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Signinscreen())
        );
      }
      catch (e) {
        MySnackBar().ShowSnackbarError(context, e.toString());
      }
    }
  }

  void DeleteDoc(String id) async
  {
    try {
      await userServices.delDocument(id);
      Utils().toastMessegessuccess("Task Deleted");
    }
    catch (e) {
      MySnackBar().ShowSnackbarError(context, "Error while Deleting data");
    }
  }


  void updateDoc(String id, String newTitle) async {
    try {
      await userServices.UpdateDoc(id, newTitle);
      Utils().toastMessegessuccess("Task Updated!");
    } catch (e) {
      MySnackBar().ShowSnackbarError(context, "Error while updating data");
    }
  }






    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('H O M E  ',
            style: TextStyle(
                color: Colors.white60
            ),
          ),
          automaticallyImplyLeading: false,
          iconTheme: IconThemeData(
            color: Colors.white60, // Change icon color to white
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF142A4A), Color(0xFF1E3A5F)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 10, top: 10, bottom: 7),
              child: InkWell(
                onTap: logoutuser,
                child: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(19)
                  ),
                  child: Center(
                      child: Icon(FontAwesome.arrow_right_from_bracket_solid,
                        color: Color(0xfffbad5f),
                        size: 20,
                      )
                  ),
                ),
              ),
            )
          ],
        ),

        body: Column(
          children: [
            StreamBuilder<List<Map<String, dynamic>>>(
                stream: userServices.GetUserData(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError) {
                    return Center(
                        child: Text("Error loading files! ${snapshot.error}"));
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('Nothing is Saved'));
                  }

                  return Expanded(
                    child: ListView.builder(
                        itemCount: snapshot.data!.length,

                        itemBuilder: (context, index) {
                          final myFile = snapshot.data![index];

                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            child: MyShowdatacontainer(
                                title: myFile["title"].toString(),
                                id: myFile["id"].toString(),
                                Ondelete: DeleteDoc,
                                onUpdate:updateDoc
                            ),
                          );
                        }
                    ),
                  );
                }
            ),


          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => Adddatascreen()));
          },

          child: Icon(Icons.add),

        ),


      );
    }
  }



