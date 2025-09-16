import 'package:flutter/material.dart';

String nombre = "Alex Johnson";
String cargo = "Product Designer";
String desc =
    "Creative designer with 5+ years of experience crafting beautiful digital experiences.";
int proyectos = 127;
int seguidores = 256;
int reconocimientos = 26;

// La función main llama a runApp para iniciar la aplicación con nuestro widget principal.
void main() => runApp(const MyApp());

// MyApp es el widget raíz de la aplicación. Es un StatelessWidget porque su estado no cambia.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Desactiva la cinta de "DEBUG" en la esquina de la app.
      debugShowCheckedModeBanner: false,
      title: 'Tarjeta de Presentación',
      // Define la pantalla de inicio de la aplicación.
      home: Scaffold(
        // La barra de aplicación en la parte superior.
        appBar: AppBar(title: Text('Tarjeta de Presentación')),
        // El cuerpo de la pantalla ahora contiene una Columna para organizar widgets verticalmente.
        body: Column(
          // 'children' es una lista de widgets que se mostrarán dentro de la Columna.
          children: <Widget>[
            // 1. Icono para simular la imagen de perfil.
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,

              children: [
                Container(
                  height: 90.0,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xff1f005c),
                        Color(0xff5b0060),
                        Color(0xff870160),
                        Color(0xffac255e),
                        Color(0xffca485c),
                        Color(0xffe16b5c),
                        Color(0xfff39060),
                        Color(0xffffb56b),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 25.0,
                  child: CircleAvatar(
                    radius: 50.0,
                    backgroundImage: AssetImage('assets/images/profile.png'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 50.0),
            // 2. Texto para el nombre, con estilo para hacerlo grande y en negrita.
            Text(
              'Alex Johnson',
              style: TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold),
            ),

            // 3. Texto para el título/profesión con un estilo más sutil.
            Text(
              'Product Designer',
              style: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),

            // 4. Texto para la descripción breve.
            Container(
              padding: EdgeInsets.all(20.0),
              alignment: Alignment.center,
              child: Text(
                'Apasionado por crear experiencias de usuario intuitivas y hermosas.',
                textAlign: TextAlign.center,
              ),
            ),

            Container(
              color: Colors.white,
              padding: EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text(
                        proyectos.toString(),
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      Text('Proyectos'),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        seguidores.toString(),
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      Text('Seguidores'),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        reconocimientos.toString(),
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      Text('Reconocimientos'),
                    ],
                  ),
                ],
              ),
            ),

            // 5. Una Fila para organizar los iconos de redes sociales horizontalmente.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              // 'children' de la Fila para alinear los iconos uno al lado del otro.
              children: <Widget>[
                Icon(Icons.facebook),
                Icon(Icons.alternate_email),
                Icon(Icons.public),
                Icon(Icons.phone),
              ],
            ),

            Row(
              // 'children' de la Fila para alinear los iconos uno al lado del otro.
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                //Espacio para el botón.
              ],
            ),
            SizedBox(height: 60.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                Row(
                  children: [
                    Icon(Icons.share),
                    SizedBox(width: 4),
                    Text('Share'),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.file_download),
                    SizedBox(width: 4),
                    Text('Save'),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
