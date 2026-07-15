import 'package:flutter/material.dart';

class EndDrawerPerso extends StatefulWidget {
  const EndDrawerPerso({super.key});

  @override
  State<EndDrawerPerso> createState() => _EndDrawerPersoState();
}

class _EndDrawerPersoState extends State<EndDrawerPerso> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          SizedBox(
            height: 120,
            child: DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary, // Couleur de fond du DrawerHeader
              ),
              child: const Text('Menu'),
            ),
          ),
          ListTile(
            tileColor: Theme.of(context).colorScheme.secondary, // Couleur de fond du ListTile
            leading: const Icon(Icons.home),
            title: const Text('Accueil'),
            onTap: () {
              // Action à effectuer lors du clic sur l'élément de menu "Accueil"
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/page-accueil", // Remplace la route actuelle par la page d'accueil
                (predicate) => false, // Supprime toutes les routes précédentes de la pile de navigation
              );
            },
          ),
          Divider(
            color: Theme.of(context).colorScheme.tertiary,thickness: 2, // Couleur du séparateur // Épaisseur du séparateur
        ),
        ListTile(
          tileColor: Theme.of(context).colorScheme.secondary, // Couleur de fond du ListTile
          leading: Icon(Icons.countertops),
          title: Text('Compteur'),
          onTap: () {
            // Action à effectuer lors du clic sur l'élément de menu "Compteur"
            Navigator.pushNamedAndRemoveUntil(
              context,
              "/Page-compteur", // Remplace la route actuelle par la page du compteur
              (predicate) => false, // Supprime toutes les routes précédentes de la pile de navigation
            );
          },
        ),
        Divider(
          color: Theme.of(context).colorScheme.tertiary,thickness: 2, // Couleur du séparateur // Épaisseur du séparateur
        ),
        ListTile(
          tileColor: Theme.of(context).colorScheme.secondary, // Couleur de fond du ListTile
          leading: Icon(Icons.person),
          title: Text('Détails des profil'),
          onTap: () {
            // Action à effectuer lors du clic sur l'élément de menu "Paramètres"
            Navigator.pushNamedAndRemoveUntil(
              context,
              "/Page-details-profil", // Remplace la route actuelle par la page des paramètres
              (predicate) => false, // Supprime toutes les routes précédentes de la pile de navigation
            );
          },
        ),
        Divider(
          color: Theme.of(context).colorScheme.tertiary,thickness: 2, // Couleur du séparateur // Épaisseur du séparateur
        ),
        ListTile(
          tileColor: Theme.of(context).colorScheme.secondary, // Couleur de fond du ListTile
          leading: Icon(Icons.store),
          title: Text('Boutique'),
          onTap: () {
            // Action à effectuer lors du clic sur l'élément de menu "Paramètres"
            Navigator.pushNamedAndRemoveUntil(
              context,
              "/Page-boutique", // Remplace la route actuelle par la page des paramètres
              (predicate) => false, // Supprime toutes les routes précédentes de la pile de navigation
            );
          },
        ),
        Divider(
          color: Theme.of(context).colorScheme.tertiary,thickness: 2, // Couleur du séparateur // Épaisseur du séparateur
        ),
        ],
      ),
    );
  }
}