import 'package:flutter/material.dart';

class textfield1 extends StatelessWidget {
  final TextEditingController mycontorller;
  final hinttext;
  final Widget? icon;
  textfield1({
    super.key,
    required this.hinttext,
    required this.icon,
    required this.mycontorller,
  });
  Color myColor1 = Color(0xFF19183B);
  Color myColor2 = Color.fromARGB(255, 110, 141, 154);
  Color myColor3 = Color(0xFFA1C2BD);
  Color myColor4 = Color(0xFFE7F2EF);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: TextFormField(
        controller: mycontorller,
        // ignore: body_might_complete_normally_nullable
        validator: (value) {
          if (value! == "") {
            return "Erorr";
          }
        },
        decoration: InputDecoration(
          fillColor: Colors.grey,
          filled: true,
          hintText: hinttext,
          hintStyle: TextStyle(
            color: myColor1,
            fontSize: 20,
            fontWeight: FontWeight.w300,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
            borderSide: BorderSide(color: Colors.orange, width: 2),
          ),
          prefixIcon: icon,
        ),
      ),
    );
  }
}

class custombutton extends StatelessWidget {
  final Title;
  final void Function()? onPressed;
  custombutton({super.key, this.Title, this.onPressed});
  Color myColor1 = Color(0xFF19183B);
  Color myColor2 = Color.fromARGB(255, 110, 141, 154);
  Color myColor3 = Color(0xFFA1C2BD);
  Color myColor4 = Color(0xFFE7F2EF);
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      onPressed: onPressed,
      color: myColor1,
      child: Text(
        Title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w900,
          color: myColor2,
        ),
      ),
    );
  }
}
