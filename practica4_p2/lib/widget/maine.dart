
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Maine extends StatefulWidget{
  const Maine({super.key});

  @override
  State<StatefulWidget> createState() {
    return Base();
  }
}

class Base extends State<Maine> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Navigator Drawer',
        style: TextStyle(
          color: const Color.fromARGB(255, 152, 0, 78),
        ),
        ),
        backgroundColor: const Color.fromARGB(255, 225, 122, 164),
      ),
      drawer: Drawer(
        child: ListView(//Lista
        padding: EdgeInsets.all(5),
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 249, 144, 179),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage('assets/home.png'),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Aplicacion',
                      style: TextStyle(
                        fontSize: 24,
                        fontFamily: "Times New Roman",
                        fontStyle: FontStyle.italic, //tipo de letra
                      ),
                      ),
                      Text('Desarrollada por',
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: "Arial Arraow",
                        fontStyle: FontStyle.normal, //tipo de letra
                      ),
                      ),
                      Text('Brendita',
                      style: TextStyle(
                        fontSize: 18,
                        fontFamily: "Times New Roman",
                        fontStyle: FontStyle.italic, //tipo de letra
                      ),
                      ),
                    ],
                  ),
                )
              ],
          ),
          ),
          ListTile(
            leading: Icon(Icons.add_a_photo),
            title: Text('Home'),
          ),
          ListTile(
            leading: Icon(Icons.add_shopping_cart),
            title: Text('Lista'),
          ),
          ListTile(
            leading: Icon(Icons.airplanemode_active),
            title: Text('Datos'),
          ),
        ],
        ),
      ),
    );

  }
}