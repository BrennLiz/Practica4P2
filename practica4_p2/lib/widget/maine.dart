
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:practica4_p2/paginas/datos.dart';
import 'package:practica4_p2/paginas/home.dart';
import 'package:practica4_p2/paginas/listas.dart';

class Maine extends StatefulWidget{
  const Maine({super.key});

  @override
  State<StatefulWidget> createState() {
    return Base();
  }
}

class Base extends State<Maine> {
int _index = 0;
final List<Widget> _paginas=[ //Mandar a la pagina correspondiente
  Home(),
  Listas(),
  Datos(),
];
void _clickIndex(int i){
  setState(() {
    _index = i;
  });
}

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
            onTap: (){
              _clickIndex(0); //(0) es la posicion en la que se encuentra
              Navigator.pop(context);
            }, //detectar hacer click
          ),
          ListTile(
            leading: Icon(Icons.add_shopping_cart),
            title: Text('Lista'),
            onTap: (){
              _clickIndex(1);
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: Icon(Icons.airplanemode_active),
            title: Text('Datos'),
            onTap: (){
              _clickIndex(2);
              Navigator.pop(context);
            },
          ),
        ],
        ),
      ),
      body: _paginas[_index],
    );

  }
}