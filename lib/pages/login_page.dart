import "package:flutter/material.dart";
import "../utils/routes.dart";
import "dart:async";
import "package:velocity_x/velocity_x.dart";

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String name = "";
  bool changeButton = false;
  bool changeIcon = false;
  final _formKey = GlobalKey<FormState>();

  moveToHome(BuildContext context) async {
    if (_formKey.currentState?.validate() == true) {
      setState(() {
        changeButton = true;
      });
      Timer(Duration(milliseconds: 100), () {
        setState(() {
          changeIcon = true;
        });
      });

      await Future.delayed(Duration(milliseconds: 700));
      await Navigator.pushNamed(context, MyRoutes.homeRoute);
      setState(() {
        changeButton = false;
      });
      Timer(Duration(milliseconds: 100), () {
        setState(() {
          changeIcon = false;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.theme.canvasColor,
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: 60.0),
              Image.asset("assets/images/login_image.png", fit: BoxFit.cover),
              SizedBox(height: 10.0),
              Text(
                "Welcome $name",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20.0),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 16.0,
                  horizontal: 32.0,
                ),
                child: Column(
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        hintText: "Enter username",
                        labelText: "Username",
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Username can't be Empty";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        name = value;
                        setState(() {});
                      },
                    ),
                    TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Enter password",
                        labelText: "Password",
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Password can't be Empty";
                        } else if (value.length < 6) {
                          return "Password length should be atleast 6";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 60.0),

                    Material(
                      color: context.theme.focusColor,
                      borderRadius: BorderRadius.circular(
                        changeButton ? 60 : 15,
                      ),
                      child: InkWell(
                        onTap: () => moveToHome(context),

                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 600),
                          width: changeButton ? 50 : 110,
                          height: changeButton ? 50 : 50,

                          alignment: Alignment.center,

                          child: changeIcon
                              ? Icon(Icons.done, color: Colors.white)
                              : Text(
                                  "Login",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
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
    );
  }
}
