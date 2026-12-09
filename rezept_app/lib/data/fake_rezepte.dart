import '../models/rezepte.dart';

final List<Rezepte> fakeRecipes = [
  Rezepte(
    name: 'Tomaten-Omelett',
    zutaten: ['Ei', 'Tomate', 'Käse'],
    zubereitung: [
      'Tomaten klein schneiden.',
      'Eier in einer Schüssel verquirlen.',
      'Tomaten in einer Pfanne anbraten.',
      'Eier hinzufügen und stocken lassen.',
      'Käse darüber geben.',
    ],
    kochenZeit: 15,
  ),

  Rezepte(
    name: 'Tomaten-Käse-Pasta',
    zutaten: ['Tomate', 'Käse', 'Nudeln'],
    zubereitung: [
      'Nudeln in Salzwasser kochen.',
      'Tomaten klein schneiden.',
      'Tomaten in einer Pfanne anbraten.',
      'Käse hinzufügen.',
      'Mit den Nudeln vermischen.',
    ],
    kochenZeit: 20,
  ),

  Rezepte(
    name: 'Käse-Rührei',
    zutaten: ['Ei', 'Käse'],
    zubereitung: [
      'Eier verquirlen.',
      'Butter in einer Pfanne erhitzen.',
      'Eier hinzufügen und verrühren.',
      'Käse hinzufügen und schmelzen lassen.',
    ],
    kochenZeit: 10,
  ),

  Rezepte(
    name: 'Gemüsepfanne',
    zutaten: ['Tomate', 'Paprika', 'Zwiebel'],
    zubereitung: [
      'Gemüse waschen und klein schneiden.',
      'Zwiebeln in einer Pfanne anbraten.',
      'Paprika und Tomaten hinzufügen.',
      'Alles zusammen garen.',
    ],
    kochenZeit: 20,
  ),

  Rezepte(
    name: 'Milchshake',
    zutaten: ['Milch', 'Banane'],
    zubereitung: [
      'Banane schälen und klein schneiden.',
      'Milch und Banane in einen Mixer geben.',
      'Alles cremig mixen.',
    ],
    kochenZeit: 5,
  ),
];