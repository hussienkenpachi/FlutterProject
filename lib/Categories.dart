import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:practice/Cart.dart';
import 'package:practice/Home.dart';
import 'package:practice/favourits.dart';
import 'package:practice/login.dart';

class Categories extends StatefulWidget {
  final data1;

  const Categories({super.key, required this.data1});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  CollectionReference favourit = FirebaseFirestore.instance.collection(
    'favourit',
  );

  Future<void> addtofavourit() {
    // Call the user's CollectionReference to add a new user
    return favourit
        .add({
          "productimage": widget.data1['image'],
          'Productname': widget.data1['Text'], // John Doe
          'product price': widget.data1['price'], // Stokes and Sons
        })
        .then((value) => print("User Added"))
        .catchError((error) => print("Failed to add user: $error"));
  }

  CollectionReference Cart = FirebaseFirestore.instance.collection('Cart');

  Future<void> addtooCart() {
    // Call the user's CollectionReference to add a new user
    return Cart.add({
          "productimage": widget.data1['image'],
          'Productname': widget.data1['Text'], // John Doe
          'product price': widget.data1['price'], // Stokes and Sons
        })
        .then((value) => print("User Added"))
        .catchError((error) => print("Failed to add user: $error"));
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
              leading: Icon(Icons.favorite, size: 30),
              title: Text("Favourits", style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => favourits()));
              },
            ),
            ListTile(
              leading: Icon(Icons.shopping_cart, size: 30),
              title: Text("Cart", style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => Practice()));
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
      body: ListView(
        children: [
          Container(height: 60),
          Image(image: AssetImage(widget.data1['image']), height: 200),
          SizedBox(height: 20),
          Text(
            widget.data1['Text'],
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          Text(
            widget.data1['price'],
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "COLOR : ",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.grey,
                ),
                height: 20,
                width: 20,
              ),
              Text(
                "  GREY  ",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color.fromARGB(255, 0, 0, 0),
                ),
                height: 20,
                width: 20,
              ),
              Text(
                "  BLACK",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 30),
          Container(
            margin: EdgeInsets.only(left: 50, right: 50),
            child: MaterialButton(
              onPressed: () {
                addtooCart();
              },
              color: Colors.black,
              textColor: Colors.white,
              child: Text("ADD TO CART"),
            ),
          ),
          SizedBox(height: 15),
          Container(
            margin: EdgeInsets.only(left: 50, right: 50),
            child: MaterialButton(
              onPressed: () {
                addtofavourit();
              },
              color: Colors.orange,
              textColor: Colors.black,
              child: Text("ADD TO FAVOURIT"),
            ),
          ),
        ],
      ),
    );
  }
}
