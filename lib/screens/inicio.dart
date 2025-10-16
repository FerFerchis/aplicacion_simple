import 'package:aplicacion_simple/data/model/detail_response.dart';
import 'package:aplicacion_simple/data/model/response.dart';
import 'package:aplicacion_simple/data/repository.dart';
import 'package:aplicacion_simple/screens/detalle.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Pantalla principal de la aplicación.
/// Muestra la lista de personajes obtenidos desde la API de Rick and Morty.
class Inicio extends StatefulWidget {
  const Inicio({super.key});

  @override
  State<Inicio> createState() => _InicioState();
}

class _InicioState extends State<Inicio> {
  /// Variable que almacenará la respuesta futura de la API.
  Future<RickAndMortyResponse?>? _rickandmortyInfo;

  /// Instancia del repositorio que se encarga de hacer las peticiones a la API.
  final Repository _repository = Repository();

  @override
  Widget build(BuildContext context) {
    // Obtiene la información de la API cada vez que se construye el widget.
    _rickandmortyInfo = _repository.fetchRickAndMortyInfo();

    return Scaffold(
      backgroundColor: const Color(0xE2BADFF4),
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: const Text("Página principal"),
      ),
      body: Column(
        children: [
          // Título de la pantalla
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Personajes",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
          ),

          // FutureBuilder para manejar los estados de la petición HTTP
          FutureBuilder(
            future: _rickandmortyInfo,
            builder: (context, snapshot) {
              // Mientras se cargan los datos
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              }
              // Si hay un error en la conexión
              else if (snapshot.hasError) {
                return Text("Error: ${snapshot.error}");
              }
              // Si se obtuvieron los datos correctamente
              else if (snapshot.hasData) {
                var characterList = snapshot.data?.result;
                return bodyList(characterList);
              }
              // Si no hay datos disponibles
              else {
                return const Text("No hay resultados");
              }
            },
          ),
        ],
      ),
    );
  }

  /// Genera la lista visual de personajes dentro de un [Expanded].
  Expanded bodyList(List<RickAndMortyDetailResponse>? characterList) {
    return Expanded(
      child: ListView.builder(
        itemCount: characterList?.length ?? 0,
        itemBuilder: (context, index) {
          if (characterList != null) {
            return itemCharacter(characterList[index]);
          } else {
            return const Text("Error al cargar personajes");
          }
        },
      ),
    );
  }

  /// Construye la tarjeta visual para cada personaje individual.
  /// Al presionar una tarjeta, se navega hacia la pantalla de detalles.
  Padding itemCharacter(RickAndMortyDetailResponse item) => Padding(
    padding: const EdgeInsets.only(top: 8.0, bottom: 8, left: 16, right: 16),
    child: GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DetailPersonaje(character: item),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xFFFFFFFF),
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // Imagen del personaje
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                item.image,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
                alignment: const Alignment(0, -0.4),
              ),
            ),
            // Nombre del personaje
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                item.name,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
