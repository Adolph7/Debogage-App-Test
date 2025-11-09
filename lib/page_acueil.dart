import 'package:debogage_projet/model/etudiant.dart';
import 'package:flutter/material.dart';

class PageAcueil extends StatelessWidget {

  final List<Etudiant> etudiants = [
    Etudiant(nom: 'Arlice', moyenne: 17.25),
    Etudiant(nom: 'Bob', moyenne: 16.5),
    Etudiant(nom: 'Charlie', moyenne: 11.75),
    Etudiant(nom: 'David', moyenne: 12.75),
    Etudiant(nom: 'Eve', moyenne: 13.5),
  ];
// c'est tourjours mieux de definir le style de votre bouton de cette forme
 final ButtonStyle _buttonStyle = ElevatedButton.styleFrom(
  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
  backgroundColor: Colors.blue,
  foregroundColor: Colors.white,
  textStyle: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold
  ),
 );
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Liste des etudiant'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        //il faut ajouter le column par ici.
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Liste des etudiants et de leurs moyennes :',
              style: TextStyle(
                fontSize: 18
              ),
            ),
            SizedBox(height: 16,),
            Expanded(
              child: ListView.builder(
                itemCount: etudiants.length,
                itemBuilder: (context, index){
                  final etudiant = etudiants[index];
                  //pour verifier si le variable affiche les elements avec nom
                  print(etudiant.nom);
                  return Container(
                    margin: EdgeInsets.only(bottom: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10.0)
                    ),
                    // avec le gestureDetector vous pouvez detecter les gestes du client
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(
                            context, 
                            '/details',
                            arguments: etudiant
                        );
                      },
                      child: ListTile(
                        title: Text('Nom: ${etudiant.nom}'),
                        subtitle: Text('Moyenne: ${etudiant.moyenne}'),
                        //gesture detectore
                        
                      ),
                    ),
                  );
                }
              )
            ),
            ElevatedButton(
              // on appelle le button _buttonStyle ici pour donner du style au elevatedButton
              style: _buttonStyle,
              onPressed: (){
                final average = calculateMoyenne(etudiants);
                
                moyenneAlertDialog(context, average);
                
              }, 
              child: Text('Calculer la moyenne de la classe')
            )
          ],
        ),
        
      ),
    );
  }

  double calculateMoyenne(List<Etudiant> etudiants){
    double total = 0.0;

    for (var etudiant in etudiants) {
      // c'est pas important de declarer le variable ici
      //var total = 0;
      total += etudiant.moyenne; // as int : on ne pas convertir double en int ici.
    }
    return total / etudiants.length;
  }

  void moyenneAlertDialog (BuildContext context, double average) {
    showDialog(
      context: context, 
      builder: (BuildContext context){
        return AlertDialog(
          title: const Text('Moyenne. des etudiants'),
          content: Text('La moyenne des etudiants est: $average'),
          actions: [
            TextButton(
              onPressed: (){
                Navigator.of(context).pop();
              }, 
              child: Text('OK')
            ),
          ],
        );
      }
    );
  }
}