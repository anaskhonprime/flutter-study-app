import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_contacts/flutter_contacts.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  getPermission() async {
    var status = await Permission.contacts.status;
    if (status.isGranted) {
      print('Acceed');
      List<Contact> contacts = await FlutterContacts.getContacts(
        withProperties: true,
      );

      setState(() {
        names = contacts;
      });

      addName(a) {
        setState(() {
          names.add(a);
        });
      }
    } else if (status.isDenied) {
      print("Denied");
      Permission.contacts.request();
    }
  }

  var names = [];
  var total = 3;

  String newUser = '';

  void addNewUser() {
    setState(() {
      names.add(newUser.trim());
      newUser = '';
    });
  }

  void getUserName(text) {
    newUser = text;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return DialogUI(
                state: total,
                addNewUser: addNewUser,
                getUserName: getUserName,
              );
            },
          );
        },
      ),

      appBar: AppBar(
        title: Text("Home", style: TextStyle(color: Colors.white)),
        backgroundColor: Color.fromARGB(255, 74, 50, 184),
        actions: [
          IconButton(
            onPressed: () {
              getPermission();
            },
            icon: Icon(Icons.contacts),
          ),
        ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(30),
        itemCount: names.length,
        itemBuilder: (c, i) {
          return ListTile(
            leading: Icon(Icons.contact_mail),
            title: Text(names[i]),
          );
        },
      ),
    );
  }
}

class DialogUI extends StatelessWidget {
  DialogUI({super.key, this.state, required this.addNewUser, this.getUserName});

  final state;
  final getUserName;
  final addNewUser;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        "Contact",
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      ),
      content: TextField(
        onChanged: (text) {
          getUserName(text);
        },
        keyboardType: TextInputType.phone,
        decoration: InputDecoration(border: UnderlineInputBorder()),
      ),

      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("Cancel"),
        ),
        TextButton(
          onPressed: () {
            addNewUser();
            Navigator.pop(context);
          },
          child: Text('Add'),
        ),
      ],
    );
  }
}

     // 5%




