import 'package:flutter/material.dart';
import '../models/utilisateur.dart';

// StatelessWidget : cet écran n'a rien qui change tout seul, donc pas d'état.
class AccueilScreen extends StatelessWidget {
  final Utilisateur utilisateur;                       // l'utilisateur connecté
  const AccueilScreen({super.key, required this.utilisateur});

  // Renvoie les entrées du menu selon le rôle (d'après le cahier des charges).
  List<String> _menu() {
    switch (utilisateur.role) {
      case Role.chef:
        return ['Planning des équipes', 'Référentiel', 'Suivi journalier', 'Suivi semestriel'];
      case Role.agent:
        return ['Mon affectation', 'Saisie des index', 'Niveaux des retenues',
                'Produits chimiques', 'Passation de quart'];
      case Role.laborantin:
        return ['Prélèvements (toutes les 2 h)', 'Mesures chlore, pH, turbidité'];
    }
  }

  @override
  Widget build(BuildContext context) {
    final menu = _menu();                              // la liste pour ce rôle
    return Scaffold(
      appBar: AppBar(title: Text('Bonjour ${utilisateur.username}')), // ${...} insère une valeur
      body: ListView.builder(                          // liste qui ne construit que ce qui est visible
        itemCount: menu.length,                        // nombre de lignes
        itemBuilder: (context, i) => ListTile(         // une ligne par entrée
          title: Text(menu[i]),
          trailing: const Icon(Icons.chevron_right),   // petite flèche à droite
          onTap: () {},                                // action au clic : vide pour l'instant
        ),
      ),
    );
  }
}
