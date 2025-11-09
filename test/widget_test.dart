// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:debogage_projet/page_acueil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:debogage_projet/main.dart';

void main() {
  testWidgets('Test de navigation avec Hero', (WidgetTester tester) async {
    // Créer un NavigatorObserver
    final navigatorObserver = MockNavigatorObserver();

    // Ajouter le NavigatorObserver au MaterialApp
    await tester.pumpWidget(
      MaterialApp(
        navigatorObservers: [navigatorObserver],
        home:  PageAcueil(),
      ),
    );

    // Attendez que l’interface utilisateur soit rendue
    await tester.pumpAndSettle();

    // Recherchez un widget ListView
    final heroFinder = find.byType(ListView);

    // Vérifiez que le widget ListView a été trouvé
    expect(heroFinder, findsWidgets);

    // Appuyez sur le premier widget ListView trouvé
    await tester.tap(heroFinder.first);

    // Attendez que la nouvelle page soit rendue
    await tester.pumpAndSettle();

    // Vérifier que la navigation a été effectuée
    expect(navigatorObserver.pushedRoute, isA<MaterialPageRoute>());

      });
}

class MockNavigatorObserver extends NavigatorObserver {
  Route<dynamic>? pushedRoute;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    pushedRoute = route;
  }
}
