import 'package:aplicacion_simple/data/model/detail_response.dart';
import 'package:flutter/material.dart';

/// Pantalla de detalle de personaje.
///
/// Muestra la información completa de un personaje de la serie
/// Rick and Morty, incluyendo su imagen, nombre, especie, género,
/// estado, origen, localización y otros datos proporcionados por la API.
class DetailPersonaje extends StatelessWidget {
  /// Objeto que contiene los datos del personaje seleccionados desde la lista.
  final RickAndMortyDetailResponse character;

  /// Constructor del widget, recibe el personaje a mostrar.
  const DetailPersonaje({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xE2BADFF4),
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: Text("Información de ${character.name}"),
      ),

      /// El cuerpo principal se puede desplazar si el contenido excede el tamaño de la pantalla.
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),

          /// Contenedor que encierra toda la información del personaje.
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: const Color(0xFFFFFFFF),
              boxShadow: [
                BoxShadow(
                  color: Colors.black,
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Imagen del personaje (encabezado visual principal).
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      character.image,
                      height: 350,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      alignment: const Alignment(0, -0.4),
                    ),
                  ),
                ),

                /// Sección de nombre destacada.
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    "Nombre: ${character.name}",
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),

                /// Campos informativos con estilo uniforme.
                infoText("Estatus", character.status),
                infoText("Especie", character.species),
                infoText(
                  "Tipo",
                  character.type.isNotEmpty
                      ? character.type
                      : "No especificado",
                ),
                infoText("Género", character.gender),
                infoText("Lugar de Origen", character.origin),
                infoText("Localización Actual", character.location),
                infoText("Fecha de creación", character.created),
                infoText("URL del Personaje", character.url),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Widget auxiliar que genera un texto informativo con estilo uniforme.
  ///
  /// [title] es la etiqueta del campo, mientras que [value] es el valor mostrado.
  Widget infoText(String title, String value) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        "$title: $value",
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}
