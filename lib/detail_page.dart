import 'package:debogage_projet/model/etudiant.dart';
import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  // je viens de instancialiser la classe Etudiant
  final Etudiant etudiant;
  const DetailPage({required this.etudiant});

  @override
  Widget build(BuildContext context) {
    //j'utilise pas cette methode pour pouvoir tester la classe
    //final etudiant = ModalRoute.of(context)!.settings.arguments as Etudiant;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Details de l\'etudiant'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Nom de l\'etudiant : ${etudiant.nom}',
              style: TextStyle(fontSize: 18),
            ),
            Text(
              'Moyenne : ${etudiant.moyenne}',
              style: TextStyle(
                fontSize: 18
              ),
            )
          ],
        ),
      ),
    );
  }
}