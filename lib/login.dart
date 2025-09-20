import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:practice/custom.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ignore: camel_case_types
class loginpage extends StatefulWidget {
  const loginpage({super.key});

  @override
  State<loginpage> createState() => _loginpageState();
}

// ignore: camel_case_types
class _loginpageState extends State<loginpage> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController loginemail = TextEditingController();
  TextEditingController loginpassword = TextEditingController();
  Color myColor1 = Color(0xFF19183B);
  Color myColor2 = Color.fromARGB(255, 110, 141, 154);
  Color myColor3 = Color(0xFFA1C2BD);
  Color myColor4 = Color(0xFFE7F2EF);

  Future<UserCredential> logiINWithGoogle() async {
    // Trigger the authentication flow
    final GoogleSignInAccount? googleUser = await GoogleSignIn.instance
        .authenticate();

    // Obtain the auth details from the request
    final GoogleSignInAuthentication googleAuth = googleUser!.authentication;

    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    // Once signed in, return the UserCredential
    return await FirebaseAuth.instance.signInWithCredential(credential);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: myColor1,
        title: Padding(
          padding: const EdgeInsets.only(left: 90),
          child: Row(
            children: [
              Text(
                "E-commerce",
                style: TextStyle(
                  color: myColor2,
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "  App",
                style: TextStyle(
                  color: myColor3,
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
      // #################################---BODY---######################################33
      body: Form(
        key: formKey,
        child: Container(
          decoration: BoxDecoration(color: myColor1),
          child: Center(
            child: Container(
              decoration: BoxDecoration(
                color: myColor2,
                borderRadius: BorderRadius.circular(50),
              ),
              height: 500,
              width: 300,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: 30),
                  Transform.translate(
                    offset: Offset(-90, 15),
                    child: Text(
                      "Email",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                  textfield1(
                    hinttext: "Email",
                    icon: Icon(Icons.email, color: myColor1),
                    mycontorller: loginemail,
                  ),
                  Transform.translate(
                    offset: Offset(-60, 10),
                    child: Text(
                      "Password",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                  textfield1(
                    hinttext: "Password",
                    icon: Icon(Icons.password, color: myColor1),
                    mycontorller: loginpassword,
                  ),
                  Column(
                    children: [
                      custombutton(
                        Title: "Login",
                        onPressed: () async {
                          SharedPreferences sharedPreferences =
                              await SharedPreferences.getInstance();
                          sharedPreferences.setString("email", loginemail.text);
                          sharedPreferences.setString(
                            "password",
                            loginpassword.text,
                          );

                          try {
                            final credential = await FirebaseAuth.instance
                                .signInWithEmailAndPassword(
                                  email: loginemail.text,
                                  password: loginpassword.text,
                                );
                            Navigator.of(context).pushReplacementNamed('home');
                          } on FirebaseAuthException catch (e) {
                            if (e.code == '==============user-not-found') {
                              print(
                                '==============No user found for that email.',
                              );
                              AwesomeDialog(
                                context: context,
                                dialogType: DialogType.error,
                                animType: AnimType.rightSlide,
                                title: 'ERROR',
                                desc: 'No user found for that email',
                              ).show();
                            } else if (e.code == 'wrong-password') {
                              print('Wrong password provided for that user.');
                              AwesomeDialog(
                                context: context,
                                dialogType: DialogType.error,
                                animType: AnimType.rightSlide,
                                title: 'ERROR',
                                desc: 'Wrong password provided for that user',
                              ).show();
                            }
                          }
                        },
                      ),
                      custombutton(
                        Title: "Login with google",
                        onPressed: () {
                          logiINWithGoogle();
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    "-------DONT HAVE ACCONT?-------",
                    style: TextStyle(color: myColor1),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: custombutton(
                      Title: "Sign UP",
                      onPressed: () {
                        Navigator.of(context).pushReplacementNamed("signup");
                      },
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
