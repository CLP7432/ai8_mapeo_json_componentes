import 'package:flutter/material.dart';
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      theme: ThemeData.dark(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Personajes Marvel y DC")),
      body: FutureBuilder(
        future: DefaultAssetBundle.of(context).loadString("assets/personajes.json"),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          var jsonData = json.decode(snapshot.data.toString());

          return ListView.builder(
            itemCount: jsonData.length,
            itemBuilder: (context, index) {
              var personaje = jsonData[index];
              return Card(
                margin: EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Image.asset(personaje["imagen_heroe"]),
                    ListTile(

                      leading: CircleAvatar(
                        backgroundImage: AssetImage(personaje["imagen_perfil"]),
                      ),
                      title: Text(
                        personaje["nombre_heroe"],
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text("Identidad: ${personaje["identidad_secreta"]}"),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(personaje["descripcion"]),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
