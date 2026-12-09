import 'package:rezept_app/data/fake_rezepte.dart';
import 'package:rezept_app/models/rezepte.dart';

class RezepteSuchen {
  List<Rezepte> sucheRezept(List<String> erkannteZutaten) {
    final zutaten = erkannteZutaten
        .map((zutat) => zutat.toLowerCase().trim())
        .toSet();

    //Rezept nach Übereinstimmung durchsuchen
    final matchRezept = fakeRecipes.where((rezept) {
      return rezept.zutaten.any(
        (zutat) => zutaten.contains(zutat.toLowerCase().trim()),
      );
    }).toList();

    //Rezept nach vorhandener Zutaten sortieren
    matchRezept.sort((a, b) {
      final scoreA = a.zutaten
          .where((zutat) => zutaten.contains(zutat.toLowerCase().trim()))
          .length;
      final scoreB = b.zutaten
          .where((zutat) => zutaten.contains(zutat.toLowerCase().trim()))
          .length;

      return scoreB.compareTo(scoreA);
    });
    return matchRezept;
  }

  //berechnet wie viele Zutaten eines Rezepts vorhanden sind
  double berechneZutaten(Rezepte rezept, List<String> erkannteZutaten) {
    final zutaten = erkannteZutaten
        .map((zutat) => zutat.toLowerCase().trim())
        .toSet();

    final uebereinstimmung = rezept.zutaten
        .where((zutat) => zutaten.contains(zutat.toLowerCase().trim()))
        .length;
    return uebereinstimmung / rezept.zutaten.length * 100;
  }
}
