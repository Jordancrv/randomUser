class RandomUser {
  final String nombre;
  final String email;
  final String imagen;

  RandomUser({
    required this.nombre,
    required this.email,
    required this.imagen,
  });

  factory RandomUser.fromJson(Map<String, dynamic> json) {
    final user = json['results'][0];

    return RandomUser(
      nombre: "${user['name']['first']} ${user['name']['last']}",
      email: user['email'],
      imagen: user['picture']['large'],
    );
  }
}













