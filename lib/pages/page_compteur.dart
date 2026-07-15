import 'package:app_api_rest_boutique/components/end_drawer_perso.dart';
import 'package:flutter/material.dart';

class PageCompteur extends StatefulWidget {
  const PageCompteur({super.key});

  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

class _PageCompteurState extends State<PageCompteur> {

  int compteur = 0; // Variable locale, réinitialisée à chaque reconstruction du widget

  @override
  Widget build(BuildContext context) {
    print("Construction de la page compteur"); // Message affiché à chaque reconstruction du widget

    return SafeArea(
      top: true,
      bottom: true,
      child: Scaffold(
        endDrawer: EndDrawerPerso(),
        appBar: AppBar(
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
          title: const Text('Page Compteur'),
        ),
        body: Center(
          child: Container(
            margin: const EdgeInsets.all(10),
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 3,
              ),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Valeur:',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  '$compteur',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  'Cliquez sur le bouton pour incrémenter le compteur',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            //print('vous avez cliqué sur le bouton');
            setState(() {
              compteur++; // Incrémente le compteur et déclenche la reconstruction du widget
            });
            print('la valeur du compteur est  : $compteur'); // Affiche la valeur du compteur après l'incrémentation
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}