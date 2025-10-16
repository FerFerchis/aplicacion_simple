import 'package:aplicacion_simple/screens/inicio.dart';
import 'package:flutter/material.dart';

/// Función principal del programa.
///
/// Es el punto de entrada de la aplicación Flutter.
/// Llama a la función [runApp] para iniciar la ejecución de la app,
/// cargando el widget raíz [MainApp].
void main() {
  runApp(const MainApp());
}

/// Widget principal de la aplicación.
///
/// [MainApp] es un widget de tipo [StatelessWidget] que configura
/// la estructura base de la aplicación, incluyendo el uso de [MaterialApp],
/// el cual define el tema visual y la pantalla inicial.
class MainApp extends StatelessWidget {
  /// Constructor constante del widget principal.
  ///
  /// Utiliza la clave [super.key] para la gestión interna de Flutter.
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Define la pantalla inicial que se mostrará al abrir la aplicación.
      home: Inicio(),
    );
  }
}