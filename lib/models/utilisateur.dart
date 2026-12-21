// Les trois rôles du cahier des charges. Les noms sont ceux que le back enverra.
enum Role { chef, agent, laborantin }

// Une classe décrit "ce qu'est" un utilisateur dans l'application.
class Utilisateur {
  final int id;            // identifiant unique
  final String username;   // identifiant de connexion
  final Role role;         // le rôle, parmi les trois ci-dessus

  // "required" oblige à fournir les trois valeurs.
  Utilisateur({required this.id, required this.username, required this.role});

  // Fabrique un Utilisateur à partir d'un JSON (une Map). Servira avec la vraie API.
  factory Utilisateur.fromJson(Map<String, dynamic> json) {
    return Utilisateur(
      id: json['id'],
      username: json['username'],
      role: Role.values.byName(json['role']),      // texte "chef" -> Role.chef
    );
  }
}
