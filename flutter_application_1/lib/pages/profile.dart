import 'package:flutter/material.dart';
import 'package:flutter_application_1/custom/accountcustm.dart';

import 'package:flutter_application_1/login.dart';
import 'package:flutter_application_1/service/edituser.dart';
import 'package:flutter_application_1/models/model.dart';
import 'package:flutter_application_1/viewlist/orders.dart';

import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<Profile> {
  Person? currentUser;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    int? uid = prefs.getInt('currentUid');

    final box = Hive.box<Person>('personBox');

    if (uid != null) {
      currentUser = box.values.firstWhere(
        (user) => user.uid == uid,
        orElse: () => Person(uid: 0, name: "", email: "", password: ""),
      );
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFF6FAF8E)],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 150),

              CircleAvatar(
                radius: 55,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, size: 55, color: Colors.white),
              ),

              SizedBox(height: 15),

              Text(
                currentUser?.name ?? "",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1B5E20),
                ),
              ),

              SizedBox(height: 5),

              Text(
                currentUser?.email ?? "",
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),

              SizedBox(height: 20),

              Accountcustm(
                title: "Personal Information",
                deleticon: Icons.keyboard_arrow_right,
                onTap: () async {
                  await Edituser.updateUser(context);
                  await loadUser();
                },
              ),

              Accountcustm(
                title: "Orders",
                deleticon: Icons.keyboard_arrow_right,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Orders()),
                  );
                },
              ),

              Accountcustm(
                title: "Logout",
                deleticon: Icons.keyboard_arrow_right,
                onTap: () async {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("Logout"),
                      content: Text("Are you sure you want to logout?"),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("Cancel"),
                        ),
                        TextButton(
                          onPressed: () async {
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.setBool('isLoggin', false);
                            await prefs.remove('currentUid');

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => Login()),
                            );
                          },
                          child: Text("Logout"),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
