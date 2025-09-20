import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:practice/Cart.dart';
import 'package:practice/Categories.dart';
import 'package:practice/about.dart';
import 'package:practice/favourits.dart';
import 'package:practice/settings.dart';

class Practice extends StatefulWidget {
  const Practice({super.key});

  @override
  State<Practice> createState() => _PracticeState();
}

class _PracticeState extends State<Practice> {
  List category = [
    {"title": "men's clothing", "Icon": Icon(Icons.man, size: 40)},
    {"title": "Cars", "Icon": Icon(Icons.car_repair_rounded, size: 40)},
    {"title": "womans's clothing", "Icon": Icon(Icons.woman_rounded, size: 40)},
    {"title": "fruits", "Icon": Icon(Icons.shopping_cart, size: 40)},
    {"title": "Hats", "Icon": Icon(Icons.attach_money_outlined, size: 40)},
    {"title": "staff", "Icon": Icon(Icons.book, size: 40)},
  ];
  List products = [
    {
      "image": "Images/1.png",
      "Text": "pants",
      "subtext": "good",
      "price": "\$395",
    },
    {
      "image": "Images/2.png",
      "Text": "car",
      "subtext": "good",
      "price": "\$15000",
    },
    {
      "image": "Images/3.png",
      "Text": "boot",
      "subtext": "good",
      "price": "\$200",
    },
    {
      "image": "Images/4.png",
      "Text": "appel",
      "subtext": "good",
      "price": "\$10",
    },
    {
      "image": "Images/5.png",
      "Text": "hats",
      "subtext": "good",
      "price": "\$30",
    },
    {
      "image": "Images/6.png",
      "Text": "staff",
      "subtext": "good",
      "price": "\$5",
    },
  ];
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  String string = '';

  int get len => string.length;
  int selectedIndex = 0;

  gettoken() async {
    String? mytoken = await FirebaseMessaging.instance.getToken();
    print("###################################################");
    print(mytoken);
  }
  // eEakPX9vRSWjLDzFPn7ROg:APA91bEC4YJ4lAXT-nFQTVDNImISVfByd0x2-M1dZmYe9wz4OvoVHb66R-Uul2mpdHJHSawew7xm_RPf6LCbkluGZQbz2foTCROAJX90VUk6E6_sRFHS5UU

  @override
  void initState() {
    gettoken();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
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
                ).push(MaterialPageRoute(builder: (context) => Cart()));
              },
            ),
            ListTile(
              leading: Icon(Icons.settings, size: 30),
              title: Text("Settings", style: TextStyle(fontSize: 20)),
              onTap: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => SettingsApp()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.login_outlined, size: 30),
              title: Text("Logout", style: TextStyle(fontSize: 20)),
              onTap: () async {
                GoogleSignIn googleSignIn = GoogleSignIn.instance;
                googleSignIn.disconnect();
                await FirebaseAuth.instance.signOut();
                Navigator.of(
                  context,
                ).pushNamedAndRemoveUntil('login', (route) => false);
              },
            ),
          ],
        ),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              children: [
                Expanded(
                  child: Form(
                    key: formKey,
                    child: TextFormField(
                      decoration: InputDecoration(
                        fillColor: Colors.grey[250],
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        hintText: "Search",
                        hintStyle: TextStyle(fontSize: 19, color: Colors.grey),
                        prefixIcon: Icon(Icons.search, size: 30),
                      ),
                      onChanged: (val) {
                        setState(() {
                          string = val;
                        });
                      },
                    ),
                  ),
                ),
                SizedBox(width: 20),
                IconButton(
                  onPressed: () {
                    scaffoldKey.currentState!.openEndDrawer();
                  },
                  icon: Icon(Icons.menu, size: 30),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Text(
            "    Categories",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 20),

          // FIX: Use a horizontal ListView.builder for icons, not nested ListViews
          SizedBox(
            height: 100,

            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: category.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              Categories(data1: products[index]),
                        ),
                      );
                    },
                    child: Container(
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: Container(
                              color: Colors.grey[200],
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: category[index]['Icon'],
                              ),
                            ),
                          ),
                          Text(
                            category[index]['title'],
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Text(
            "    Best Selling",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics:
                NeverScrollableScrollPhysics(), // Add this to prevent nested scrolling issues
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio:
                  0.75, // Adjust this value to control the item height
            ),
            itemCount: products.length, // Change this to products.length
            itemBuilder: (BuildContext context, int index) {
              return InkWell(
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => About(data: products[index]),
                    ),
                  );
                },
                child: Container(
                  child: Column(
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
                          child: Image.asset(products[index]['image']),
                        ),
                      ),
                      Text(
                        products[index]['Text'],
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text("${products[index]['subtext']}"),
                      Text(
                        "${products[index]['price']}",
                        style: TextStyle(
                          color: Colors.orange,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
