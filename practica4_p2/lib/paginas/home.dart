
import 'package:flutter/material.dart';

class Home extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<Home>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Center(
                child: Text('Pagina home')
                ),
              ),
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Imagen'),
                    Image.network('https://media.tenor.com/U_aSbY-vi5MAAAAj/hello-kitty.gif'),//imagen de navegador
                  ],
                ),
                ),
                Expanded(
                  flex: 3,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                        Image.network('https://media2.giphy.com/media/v1.Y2lkPTZjMDliOTUybHMyNHR3aTc3eGY5bmJlemh4c3JxN2tyamE2NTZpdmc1c3c3dml2byZlcD12MV9pbnRlcm5hbF9naWZfYnlfaWQmY3Q9cw/lVHOm4nZ0yfFXI8cgd/200.gif'),
                        Image.network('https://ddhy2v90nvvcx.cloudfront.net/0098_durazno-rosa-flamingo-3-200x200.jpg'),
                        Image.network('https://static.vecteezy.com/system/resources/thumbnails/027/392/988/small/elegant-pastel-pink-watercolour-texture-background-free-vector.jpg'),
                        Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSc5fLN05TmZeyZi6d8mjZiyqIqzfC92fGMKg&s'),
                    ],
                  ),
                  ),
          ],
        ),
      ),
    );
  }
}