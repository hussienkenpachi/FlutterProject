import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:practice/Cart.dart';
import 'package:practice/login.dart';

class favourits extends StatefulWidget {
  const favourits({super.key});

  @override
  State<favourits> createState() => _favouritsState();
}

class _favouritsState extends State<favourits> {
  List gotdata = [];
  getdata() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection("favourit")
        .get();
    gotdata.addAll(querySnapshot.docs);
    setState(() {});
  }

  @override
  void initState() {
    getdata();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                color: Colors.orange,
              ),
              child: Text(
                "Menu",
                style: TextStyle(fontSize: 30, color: Colors.white),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home, size: 30),
              title: Text("Home", style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.info, size: 30),
              title: Text("About", style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
            ListTile(
              leading: Icon(Icons.shopping_cart, size: 30),
              title: Text("Cart", style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => Cart()));
              },
            ),
            ListTile(
              leading: Icon(Icons.login, size: 30),
              title: Text("Login", style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => loginpage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.login_outlined, size: 30),
              title: Text("Logout", style: TextStyle(fontSize: 20)),
              onTap: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.of(
                  context,
                ).pushNamedAndRemoveUntil('login', (route) => false);
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        title: Transform.translate(
          offset: Offset(-10, 0),
          child: Row(
            children: [
              Icon(Icons.ac_unit_sharp, color: Colors.orange, size: 35),
              Text(
                " E-commerec ",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              Text(
                "App",
                style: TextStyle(
                  color: Colors.orange,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: gotdata.length,
        itemBuilder: (context, i) {
          return Column(
            // Remove the Expanded widget here
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(gotdata[i]['productimage']),
                ),
              ),
              Text(
                gotdata[i]['Productname'],
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              // Text("${products[index]['subtext']}"),
              Text(
                "${gotdata[i]['product price']}",
                style: TextStyle(
                  color: Colors.orange,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
