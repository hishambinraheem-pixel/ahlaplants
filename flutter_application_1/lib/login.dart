import 'package:flutter/material.dart';
import 'package:flutter_application_1/bottombar.dart';
import 'package:flutter_application_1/models/model.dart';

import 'package:flutter_application_1/register.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _Email = TextEditingController();
  final _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage("assets/loginnn.jpg"),
          ),
        ),

        child: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 60),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/green_icon.png"),

                  Text(
                    "Login",
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.normal,
                    ),
                  ),

                  Text(
                    "Good to see you again",
                    style: TextStyle(fontSize: 25, fontStyle: FontStyle.normal),
                  ),

                  Container(
                    width: 300,

                    padding: EdgeInsets.all(5),
                    child: Column(
                      children: [
                        TextField(
                          controller: _Email,
                          decoration: InputDecoration(
                            labelText: "Email",
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 20,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 83, 114, 84),
                                width: 7.10,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 83, 114, 84),
                                width: 7.10,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        TextField(
                          controller: _password,
                          decoration: InputDecoration(
                            labelText: "Password",
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 20,
                            ),

                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 83, 114, 84),
                                width: 7.10,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 83, 114, 84),
                                width: 7.10,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF4E6E52),
                            foregroundColor: Colors.white,
                            minimumSize: Size(150, 55),
                            shape: BeveledRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(10),
                            ),
                          ),
                          onPressed: () async {
                            if (_Email.text.isEmpty || _password.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Fill both fields")),
                              );
                              return;
                            }
                            final box = Hive.box<Person>("personBox");
                            try {
                              Person user = box.values.firstWhere(
                                (u) =>
                                    u.email == _Email.text.trim() &&
                                    u.password == _password.text.trim(),
                              );

                              final prefs =
                                  await SharedPreferences.getInstance();
                              await prefs.setBool('isLoggin', true);
                              await prefs.setInt('currentUid', user.uid);
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Bottombar(),
                                ),
                              );
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Invalid Email or Password"),
                                ),
                              );
                            }
                          },
                          child: Text("Login"),
                        ),
                        SizedBox(height: 10),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Register(),
                              ),
                            );
                          },
                          child: Text(
                            "Create an Account",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
