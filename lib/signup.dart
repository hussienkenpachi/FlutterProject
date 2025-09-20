import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:practice/custom.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController signnemail = TextEditingController();
  TextEditingController signnpassword = TextEditingController();
  TextEditingController signusername = TextEditingController();
  Color myColor1 = Color(0xFF19183B);
  Color myColor2 = Color.fromARGB(255, 110, 141, 154);
  Color myColor3 = Color(0xFFA1C2BD);
  Color myColor4 = Color(0xFFE7F2EF);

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
                "Kenpachi",
                style: TextStyle(
                  color: const Color.fromARGB(255, 0, 0, 0),
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "  Zaraki",
                style: TextStyle(
                  color: Colors.orange,
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
      // ########################-----BODY----#########################################
      body: Form(
        key: formKey,
        child: Container(
          decoration: BoxDecoration(color: myColor1),
          child: Center(
            child: Container(
              decoration: BoxDecoration(
                color: myColor2,
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              height: 550,
              width: 300,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  textfield1(
                    hinttext: "Username",
                    icon: Icon(Icons.person, color: myColor1),
                    mycontorller: signusername,
                  ),
                  textfield1(
                    hinttext: "Email",
                    icon: Icon(Icons.email, color: myColor1),
                    mycontorller: signnemail,
                  ),
                  textfield1(
                    hinttext: "password",
                    icon: Icon(Icons.password),
                    mycontorller: signnpassword,
                  ),
                  Center(
                    child: custombutton(
                      Title: "Sign UP",
                      onPressed: () async {
                        try {
                          final credential = await FirebaseAuth.instance
                              .createUserWithEmailAndPassword(
                                email: signnemail.text,
                                password: signnpassword.text,
                              );
                          FirebaseAuth.instance.currentUser!
                              .sendEmailVerification();
                          Navigator.of(context).pushReplacementNamed('home');
                        } on FirebaseAuthException catch (e) {
                          if (e.code == 'weak-password') {
                            print('The password provided is too weak.');
                            AwesomeDialog(
                              context: context,
                              dialogType: DialogType.error,
                              animType: AnimType.rightSlide,
                              title: 'ERROR',
                              desc: 'The password provided is too weak.',
                            ).show();
                          } else if (e.code == 'email-already-in-use') {
                            print('The account already exists for that email.');
                            AwesomeDialog(
                              context: context,
                              dialogType: DialogType.error,
                              animType: AnimType.rightSlide,
                              title: 'ERROR',
                              desc:
                                  'The account already exists for that email.',
                            ).show();
                          }
                        } catch (e) {
                          print(e);
                        }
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
