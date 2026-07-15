import 'package:app_api_rest_boutique/pages/page_compteur.dart';
import 'package:app_api_rest_boutique/utils/app_constants.dart';
import 'package:app_api_rest_boutique/utils/routeur.dart';
import 'package:app_api_rest_boutique/utils/theme_perso.dart';
import 'package:flutter/material.dart';

void main(){
 runApp(MonAppli());
}
 class MonAppli extends StatelessWidget {
    const MonAppli({super.key});

    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            title: AppConstants.nomDeApplication,
            debugShowCheckedModeBanner: false,
            themeMode: ThemeMode.system,
            theme: ThemePerso.modeclair, //theme pour le mode clair
            darkTheme: ThemePerso.modeSombre, // attribuer le theme sombre
            initialRoute:Routeur.routeInitiale,
            onUnknownRoute: (settings) => 
                MaterialPageRoute(builder: (context) => PageCompteur(),),
            routes: Routeur.routes,
           
        );
    }
}