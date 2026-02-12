import 'package:newsapp_mvp1/news.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

// void main() {
//   runApp(Mynews());
// }
//
// class Mynews extends StatelessWidget {
//   const Mynews({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(debugShowCheckedModeBanner: false, home: News());
//   }
// }

class News extends StatefulWidget {
  const News({super.key});

  @override
  State<News> createState() => _NewsState();
}

class _NewsState extends State<News> {
  var Mykey = GlobalKey<FormState>();
  TextEditingController user_controller = TextEditingController();
  TextEditingController pass_controller = TextEditingController();
  var name = "";
  var pass = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow.shade200,
      //Appbar
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        toolbarHeight: 70,
        title: Text(
          "A-Z NEWS(24/7)",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        titleSpacing: 2,
        leading: Icon(Icons.camera, size: 30, color: Colors.black),
      ),

      body: SingleChildScrollView(
        child: Form(
          key: Mykey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              SizedBox(height: 120),

              //logo
              Icon(Icons.person, size: 80, color: Colors.blueGrey),

              SizedBox(height: 15),

              //Title
              Text(
                "Welcome to A-Z NEWS!",
                style: TextStyle(color: Colors.grey.shade700),
              ),

              SizedBox(height: 30),

              //Username
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
                child: TextFormField(
                  controller: user_controller,
                  validator: (name) {
                    if (name!.isEmpty) {
                      return "Enter a valid Name";
                    } else {
                      return null;
                    }
                  },
                  onChanged: (value) {
                    setState(() {
                      name = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: "Enter your Username",
                    suffixIcon: IconButton(
                      onPressed: () {
                        user_controller.clear();
                      },
                      icon: Icon(
                        Icons.clear,
                        size: 20,
                        color: Colors.grey.shade300,
                      ),
                    ),
                    hintStyle: TextStyle(
                      color: Colors.grey.shade600,
                      // contentPadding: EdgeInsets.all(15),
                    ),
                    contentPadding: EdgeInsets.all(20),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    fillColor: Colors.grey.shade100,
                    filled: true,
                  ),
                ),
              ),

              SizedBox(height: 20),

              //password
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
                child: TextFormField(
                  controller: pass_controller,
                  validator: (pass) {
                    if (pass!.length < 6) {
                      return "Enter Atleast 6 Characters";
                    } else {
                      return null;
                    }
                  },
                  onChanged: (value2) {
                    setState(() {
                      pass = value2;
                    });
                  },
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Enter your Password",
                    suffixIcon: IconButton(
                      onPressed: () {
                        pass_controller.clear();
                      },
                      icon: Icon(
                        Icons.clear,
                        size: 20,
                        color: Colors.grey.shade300,
                      ),
                    ),
                    hintStyle: TextStyle(
                      color: Colors.grey.shade600,
                      // contentPadding: EdgeInsets.all(15),
                    ),
                    contentPadding: EdgeInsets.all(20),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.white),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.red),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    fillColor: Colors.grey.shade100,
                    filled: true,
                  ),
                ),
              ),

              SizedBox(height: 25),

              //forget PassWord
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    width: 170,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        if (Mykey.currentState!.validate()) {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => MyAtoZ1(name: name),
                            ),
                          );
                        } else {
                          var snap = SnackBar(content: Text("Fill it"));
                          ScaffoldMessenger.of(context).showSnackBar(snap);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade100,
                        side: BorderSide(color: Colors.white),
                      ),
                      child: Text(
                        "Login",
                        style: TextStyle(color: Colors.grey.shade500),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 0, 0),
                    child: Text(
                      "Forget Password",
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.grey.shade400,
                        decorationThickness: 3,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),

              //google,facebook
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Or Else:     ",
                    style: TextStyle(color: Colors.grey.shade400),
                  ),
                  Column(
                    children: [
                      Container(
                        width: 40,
                        height: 50,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/google.png'),
                          ),
                        ),
                      ),
                      Text(
                        "Google",
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(width: 20),
                  Column(
                    children: [
                      Container(
                        width: 50,
                        height: 40,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/facebook.png'),
                          ),
                        ),
                      ),
                      Text(
                        "Facebook",
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              //footer
              SizedBox(height: 120),
              Text(
                "New User, Go to SignIn Page",
                style: TextStyle(
                  color: Colors.grey.shade500,
                  decoration: TextDecoration.underline,
                  decorationThickness: 2,
                  decorationColor: Colors.grey.shade400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
