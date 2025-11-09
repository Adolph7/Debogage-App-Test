import 'package:debogage_projet/detail_page.dart';
import 'package:debogage_projet/model/etudiant.dart';
import 'package:debogage_projet/page_acueil.dart';
import 'package:flutter/material.dart';

void main () {
  runApp(MonApp());
}

class MonApp extends StatelessWidget {
  const MonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorSchemeSeed: Colors.blue
      ),
      title: 'App Debogage',
      home: PageAcueil(),
      routes: {
        '/details': (context) => DetailPage(etudiant: Etudiant(nom: 'nom', moyenne: 12)),
      },
    );
  }
}