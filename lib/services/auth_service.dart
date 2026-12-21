import '../models/utilisateur.dart'; // ".." remonte d'un dossier : de services vers lib

class AuthService {
  // Future = le résultat arrive plus tard, comme une vraie requête réseau.
  Future<Utilisateur> connexion(String username, String motDePasse) async {
    await Future.delayed(const Duration(milliseconds: 600)); // imite le délai du serveur

    // Faux comptes de test, un par rôle, avec la forme du futur JSON.
    final Map<String, Map<String, dynamic>> comptes = {
      'chef1': {'id': 1, 'username': 'chef1', 'role': 'chef'},
      'agent1': {'id': 2, 'username': 'agent1', 'role': 'agent'},
      'labo1': {'id': 3, 'username': 'labo1', 'role': 'laborantin'},
    };

    final compte = comptes[username]; // null si le compte n'existe pas

    if (compte == null || motDePasse != '1234') {
      throw Exception('Identifiants incorrects'); // l'écran attrapera cette erreur
    }
    return Utilisateur.fromJson(compte);
  }
}
