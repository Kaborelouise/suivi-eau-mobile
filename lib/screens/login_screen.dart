import 'package:flutter/material.dart';          // les widgets Flutter
import '../models/utilisateur.dart';
import '../services/auth_service.dart';
import 'accueil_screen.dart';                    // l'écran suivant

// StatefulWidget : l'écran change (chargement, erreur), donc il a un état.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _identifiant = TextEditingController();  // lit ce qui est tapé (identifiant)
  final _motDePasse = TextEditingController();   // lit ce qui est tapé (mot de passe)
  final _service = AuthService();                // l'objet qui "parle au serveur"
  bool _chargement = false;                      // true pendant la connexion
  String? _erreur;                               // message d'erreur ; ? = peut être null

  Future<void> _seConnecter() async {
    // setState dit à Flutter : "des données ont changé, redessine l'écran".
    setState(() {
      _chargement = true;
      _erreur = null;
    });
    try {
      // await : attend la réponse du service.
      final Utilisateur u = await _service.connexion(
        _identifiant.text.trim(),   // trim enlève les espaces autour
        _motDePasse.text,
      );
      if (!mounted) return;         // si l'écran a disparu entre-temps, on s'arrête
      // Passe à l'accueil et empêche de revenir en arrière avec la flèche.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => AccueilScreen(utilisateur: u)),
      );
    } catch (e) {
      // Attrape l'exception lancée par le service.
      if (mounted) setState(() => _erreur = 'Identifiant ou mot de passe incorrect');
    } finally {
      // Exécuté dans tous les cas : on arrête l'indicateur de chargement.
      if (mounted) setState(() => _chargement = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(                               // la structure de base d'un écran
      appBar: AppBar(title: const Text('Suivi Eau')),
      body: Padding(
        padding: const EdgeInsets.all(24),         // marge autour du contenu
        child: Column(                             // empile les éléments verticalement
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _identifiant,
              decoration: const InputDecoration(labelText: 'Identifiant'),
            ),
            TextField(
              controller: _motDePasse,
              obscureText: true,                   // cache les caractères
              decoration: const InputDecoration(labelText: 'Mot de passe'),
            ),
            const SizedBox(height: 16),            // espace vide
            if (_erreur != null)                   // affiche l'erreur seulement s'il y en a une
              Text(_erreur!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 16),
            // Pendant le chargement : cercle qui tourne. Sinon : le bouton.
            _chargement
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _seConnecter,
                    child: const Text('Se connecter'),
                  ),
          ],
        ),
      ),
    );
  }
}
