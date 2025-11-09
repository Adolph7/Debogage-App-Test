import 'package:debogage_projet/detail_page.dart';
import 'package:debogage_projet/model/etudiant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Affichage des détails de l\'étudiant', (WidgetTester tester) async {
    final etudiantTest = Etudiant(nom: 'Radio 5', moyenne: 15.5);

    await tester.pumpWidget(
      MaterialApp(
        home: DetailPage(etudiant: etudiantTest),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text("Nom de l'étudiant : Radio 5"), findsOneWidget);
    expect(find.text("Moyenne : 15.5"), findsOneWidget);
  });
}

