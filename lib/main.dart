// Importa el paquete de Flutter Material Design
import 'package:flutter/material.dart';
// Importa el paquete de servicios de Flutter, específicamente rootBundle
import 'package:flutter/services.dart' show rootBundle;

// Define la función principal que inicia la aplicación
void main() {
  // Ejecuta la aplicación con el widget MyApp
  runApp(const MyApp());
}

// Define la clase MyApp que extiende de StatelessWidget
class MyApp extends StatelessWidget {
  // Declara el constructor constante con una key opcional
  const MyApp({super.key});

  // Sobrescribe el método build que describe la interfaz de usuario
  @override
  Widget build(BuildContext context) {
    // Retorna un MaterialApp que configura la aplicación
    return MaterialApp(
      // Establece el título de la aplicación
      title: 'Flutter Demo',
      // Define el tema de la aplicación
      theme: ThemeData(
        // Crea un esquema de colores a partir de un color base
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        // Habilita el uso de Material 3
        useMaterial3: true,
      ),
      // Define la pantalla principal de la aplicación
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

// Define la clase MyHomePage que extiende de StatefulWidget
class MyHomePage extends StatefulWidget {
  // Declara el constructor con parámetros requeridos
  const MyHomePage({super.key, required this.title});

  // Declara una variable final para almacenar el título
  final String title;

  // Sobrescribe el método createState para crear el estado del widget
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// Define la clase _MyHomePageState que maneja el estado de MyHomePage
class _MyHomePageState extends State<MyHomePage> {
  // Declara una variable para almacenar texto cargado desde un archivo
  String textFromFile = 'Vacio';

  // Define un método asíncrono para obtener datos de un archivo
  getData() async {
    // Carga el contenido de un archivo de texto desde los assets
    String response = await rootBundle.loadString('archivos_texto/mis_apuntes.txt');
    // Actualiza el estado con el texto cargado
    setState(() {
      textFromFile = response;
    });
  }

  // Define un método para limpiar el texto mostrado
  clear() {
    // Actualiza el estado para restablecer el texto a 'Vacio'
    setState(() {
      textFromFile = 'Vacio';
    });
  }

  // Sobrescribe el método build que describe la interfaz de usuario
  @override
  Widget build(BuildContext context) {
    // Retorna un Scaffold que proporciona la estructura básica de la pantalla
    return Scaffold(
      // Define el cuerpo de la pantalla
      body: Center(
        // Centra su hijo horizontal y verticalmente
        child: Column(
          // Alinea los hijos en el centro del eje principal
          mainAxisAlignment: MainAxisAlignment.center,
          // Lista de widgets hijos dentro de la columna
          children: [
            // Muestra el texto cargado desde el archivo
            Text(
              textFromFile,
              // Aplica el estilo de tema headlineMedium al texto
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            // Crea un botón elevado para cargar datos
            ElevatedButton(
              // Define la acción al presionar el botón
              onPressed: () {
                getData();
              },
              // Establece el texto del botón
              child: const Text('Get data'),
            ),
            // Crea un botón elevado para limpiar datos
            ElevatedButton(
              // Define la acción al presionar el botón
              onPressed: () {
                clear();
              },
              // Establece el texto del botón
              child: const Text('clear'),
            ),
          ],
        ),
      ),
    );
  }
}

/*
  Esta aplicación Flutter muestra un ejemplo sencillo de cómo leer 
  un archivo de texto guardado en los assets y desplegar su contenido en pantalla.
  
  La interfaz es básica: un área de texto que se actualiza y dos botones:
  - "Get data": carga el archivo 'archivos_texto/mis_apuntes.txt' usando rootBundle.loadString()
  y muestra su contenido en pantalla.
  - "Clear": limpia el área de texto y lo devuelve a su valor inicial ("Vacío").
  
  Para manejar los cambios se usa un StatefulWidget. Cada vez que se presiona un botón,
  el estado se actualiza con setState(), lo que provoca que la interfaz se reconstruya 
  mostrando la información correcta.
  
  En resumen, es un ejemplo práctico de cómo trabajar con archivos de texto 
  en Flutter y actualizar la interfaz de manera reactiva.
 */
