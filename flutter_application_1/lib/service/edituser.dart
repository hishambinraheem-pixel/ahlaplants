import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/model.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Edituser {
  static Future<void> updateUser(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final int? uid = prefs.getInt('currentUid');
    if (uid == null) return;

    final box = Hive.box<Person>("personBox");

    final userIndex = box.values.toList().indexWhere((u) => u.uid == uid);
    if (userIndex == -1) return;

    Person currentUser = box.getAt(userIndex)!;

    TextEditingController namecontroller = TextEditingController(
      text: currentUser.name,
    );

    TextEditingController emailcontroller = TextEditingController(
      text: currentUser.email,
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Personal Information"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namecontroller,
                decoration: InputDecoration(hintText: "Enter Name"),
              ),
              SizedBox(height: 20),
              TextField(
                controller: emailcontroller,
                decoration: InputDecoration(hintText: "Enter Email"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                Person updatedUser = Person(
                  uid: currentUser.uid,
                  name: namecontroller.text.trim(),
                  email: emailcontroller.text.trim(),
                  password: currentUser.password,
                );

                await box.putAt(userIndex, updatedUser);

                Navigator.pop(context);
              },
              child: Text("Save"),
            ),
          ],
        );
      },
    );
  }
}

class Editusers {
  static Future<void> updateUsers(BuildContext, context) async {
    TextEditingController namecontroller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Address"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namecontroller,
                decoration: InputDecoration(hintText: ""),
              ),
              SizedBox(height: 20),
            ],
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
                Navigator.pop(context);
              },
              child: Text("Save"),
            ),
          ],
        );
      },
    );
  }
}
