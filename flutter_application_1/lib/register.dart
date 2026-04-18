import 'package:flutter/material.dart';
import 'package:flutter_application_1/bottombar.dart';
import 'package:flutter_application_1/login.dart';
import 'package:flutter_application_1/models/model.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _fullnameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,

            image: AssetImage("assets/signup.jpg"),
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
                    "Register",
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.normal,
                    ),
                  ),

                  Text(
                    "Create your new account",
                    style: TextStyle(fontSize: 25, fontStyle: FontStyle.normal),
                  ),

                  Container(
                    width: 300,

                    padding: EdgeInsets.all(5),
                    child: Column(
                      children: [
                        TextField(
                          controller: _fullnameController,
                          decoration: InputDecoration(
                            labelText: "Full Name",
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
                          controller: _emailController,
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
                          controller: _passwordController,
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
                            if (_fullnameController.text.isEmpty ||
                                _emailController.text.isEmpty ||
                                _passwordController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Fill all fields")),
                              );
                              return;
                            }

                            final box = Hive.box<Person>('personBox');

                            final alreadyUser = box.values.any(
                              (user) =>
                                  user.email == _emailController.text.trim(),
                            );

                            if (alreadyUser) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Email already exists")),
                              );
                              return;
                            }

                            int newUid = box.length + 1;

                            Person newPerson = Person(
                              uid: newUid,
                              name: _fullnameController.text.trim(),
                              email: _emailController.text.trim(),
                              password: _passwordController.text.trim(),
                            );

                            await box.add(newPerson);

                            final prefs = await SharedPreferences.getInstance();
                            await prefs.setBool('isLoggin', true);
                            await prefs.setInt('currentUid', newUid);

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Bottombar(),
                              ),
                            );
                          },

                          child: Text("Sign Up"),
                        ),

                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => Login()),
                            );
                          },
                          child: Text(
                            "Already have an account?",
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
