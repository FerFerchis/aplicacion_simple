import 'dart:convert';
import 'package:aplicacion_simple/data/model/response.dart';
import 'package:http/http.dart' as http;

/// Clase [Repository] que se encarga de manejar la comunicación con el API.
///
/// Esta clase implementa la lógica necesaria para realizar peticiones HTTP,
/// obtener los datos de la API de Rick and Morty y convertirlos en objetos
/// de tipo [RickAndMortyResponse].
class Repository {

  /// Metodo asincrónico que obtiene información de los personajes
  /// desde la API pública de **Rick and Morty**.
  ///
  /// Retorna un objeto [RickAndMortyResponse] con la lista de personajes
  /// si la petición es exitosa (código 200).
  /// En caso contrario, devuelve `null`.
  Future<RickAndMortyResponse?> fetchRickAndMortyInfo() async {

    // Realiza la petición HTTP GET al endpoint de personajes del API.
    final response = await http.get(
      Uri.parse("https://rickandmortyapi.com/api/character"),
    );

    // Verifica si la respuesta del servidor fue exitosa (código 200).
    if (response.statusCode == 200) {

      // Convierte la respuesta JSON en un mapa de datos de Dart.
      var decodeJson = jsonDecode(response.body);

      // Transforma el mapa JSON en una instancia del modelo RickAndMortyResponse.
      RickAndMortyResponse rickandmortyResponse =
      RickAndMortyResponse.fromJson(decodeJson);

      // Retorna la respuesta convertida en objeto.
      return rickandmortyResponse;
    } else {
      // Si ocurre un error (por ejemplo, código 404 o 500),
      // retorna null para indicar que la operación falló.
      return null;
    }
  }
}