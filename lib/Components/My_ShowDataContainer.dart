import 'package:flutter/material.dart';

class MyShowdatacontainer extends StatelessWidget {
  final String title;
  final String id;
  final Function(String) Ondelete;
  final Function(String, String) onUpdate;


  const MyShowdatacontainer({super.key,
  required this.id,
    required this.title,
    required this.Ondelete,
    required this.onUpdate
  });

  void _showUpdateDialog(BuildContext context) {
    TextEditingController controller = TextEditingController(text: title);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Title'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'New Title',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Close dialog
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                onUpdate(id, controller.text); // Call update callback
                Navigator.pop(context); // Close dialog
              }
            },
            child: const Text('Update'),
          ),
        ],

      ),
    );

  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Card(
        elevation: 5,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20), // High value to make it circular
        ),
        child: Center(
          child: ListTile(
            title: Text(title),
            subtitle: Text(id),
            trailing: PopupMenuButton(
                icon: const Icon(
                  Icons.more_vert,
                  color: Colors.grey,
                ),
                itemBuilder: (context)=>[
                  PopupMenuItem(
                      value: 1,
                      child: ListTile(
                        leading: Icon(Icons.delete),
                        title: Text("Delete"),
                        onTap: (){
                          Ondelete(id);
                          Navigator.pop(context);
                        },

                      )
                  ),
                  PopupMenuItem(
                      value: 2,
                      child: ListTile(
                        leading: Icon(Icons.update),
                        title: Text("Update"),
                        onTap: ()
                        {
                          _showUpdateDialog(context);

                        },

                      )
                  )
                ]
            ),



          ),
        ),
      ),
    );
  }
}
