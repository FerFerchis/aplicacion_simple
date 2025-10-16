/// Clase que representa el modelo de datos de un personaje individual
/// proveniente del API de Rick and Morty.
///
/// Cada instancia de esta clase contiene la información detallada
/// de un personaje, como su nombre, estado, especie, género, imagen y más.
class RickAndMortyDetailResponse {
  /// Identificador único del personaje.
  final int id;

  /// Nombre del personaje.
  final String name;

  /// Estado actual del personaje (Alive, Dead o Unknown).
  final String status;

  /// Especie a la que pertenece el personaje (por ejemplo, Human, Alien, etc.).
  final String species;

  /// Tipo del personaje (puede estar vacío si el personaje no tiene un tipo definido).
  final String type;

  /// Género del personaje (por ejemplo, Male, Female, Genderless o Unknown).
  final String gender;

  /// URL de la imagen del personaje.
  final String image;

  /// URL del personaje dentro del API de Rick and Morty.
  final String url;

  /// Fecha en que el personaje fue creado en el sistema del API.
  final String created;

  /// Nombre del lugar de origen del personaje.
  final String origin;

  /// Nombre de la localización actual del personaje.
  final String location;

  /// Constructor de la clase [RickAndMortyDetailResponse].
  ///
  /// Todos los campos son requeridos para asegurar que el objeto esté completo.
  RickAndMortyDetailResponse({
    required this.id,
    required this.name,
    required this.status,
    required this.species,
    required this.type,
    required this.gender,
    required this.image,
    required this.url,
    required this.created,
    required this.origin,
    required this.location,
  });

  /// Metodo de fábrica que crea una instancia de [RickAndMortyDetailResponse]
  /// a partir de un mapa JSON (usualmente obtenido del API).
  ///
  /// Este metodo extrae los valores de las claves del JSON y los asigna
  /// a las propiedades correspondientes del modelo.
  factory RickAndMortyDetailResponse.fromJson(Map<String, dynamic> json) {
    return RickAndMortyDetailResponse(
      id: json["id"],                           // ID numérico del personaje
      name: json["name"],                       // Nombre
      status: json["status"],                   // Estado
      species: json["species"],                 // Especie
      type: json["type"],                       // Tipo
      gender: json["gender"],                   // Género
      image: json["image"],                     // Imagen
      url: json["url"],                         // URL del personaje
      created: json["created"],                 // Fecha de creación
      origin: json["origin"]["name"],           // Origen (subobjeto con campo 'name')
      location: json["location"]["name"],       // Localización actual (subobjeto con campo 'name')
    );
  }
}