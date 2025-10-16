// Importa la clase RickAndMortyDetailResponse desde otro archivo del proyecto.
// Esta clase contiene el modelo individual de cada personaje.
import 'package:aplicacion_simple/data/model/detail_response.dart';

/// Clase que representa la respuesta general del API de Rick and Morty.
///
/// Contiene una lista de objetos de tipo [RickAndMortyDetailResponse],
/// que guardan la información detallada de cada personaje.
class RickAndMortyResponse {
  // Lista de personajes obtenidos de la respuesta JSON.
  // Cada elemento de la lista es un objeto RickAndMortyDetailResponse.
  final List<RickAndMortyDetailResponse> result;

  /// Constructor de la clase.
  /// Recibe la lista de resultados (personajes) como parámetro obligatorio.
  RickAndMortyResponse({required this.result});

  /// Metodo de fábrica que convierte un mapa JSON en una instancia de [RickAndMortyResponse].
  ///
  /// Este metodo toma el JSON completo que devuelve la API y:
  /// 1. Extrae la lista de personajes del campo "results".
  /// 2. Convierte cada elemento de esa lista en un objeto [RickAndMortyDetailResponse].
  /// 3. Devuelve un nuevo objeto [RickAndMortyResponse] con esa lista.
  factory RickAndMortyResponse.fromJson(Map<String, dynamic> json) {
    // Obtiene la lista de personajes del campo "results" dentro del JSON.
    var list = json["results"] as List;

    // Mapea cada elemento de la lista (que es un mapa JSON)
    // a un objeto RickAndMortyDetailResponse utilizando su metodo fromJson().
    List<RickAndMortyDetailResponse> characterList = list
        .map((character) => RickAndMortyDetailResponse.fromJson(character))
        .toList();

    // Retorna una nueva instancia de RickAndMortyResponse con la lista ya convertida.
    return RickAndMortyResponse(result: characterList);
  }
}
