import 'package:flutter/material.dart';

class Listas extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<Listas>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ListView(
          scrollDirection: Axis.vertical,
          children: [
            SizedBox(
              height: 300,
              width: 300,
              child:  Image.asset('assets/1.png'),
            ),
            //Image.asset('assets/2.jpg'),
            Image.asset('assets/3.jpg'),
            Image.asset('assets/4.png'),
        ],
        ),
      ),
    );
  }
}