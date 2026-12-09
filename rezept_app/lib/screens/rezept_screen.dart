import 'package:flutter/material.dart';
import '../services/rezepte_suchen.dart';

class RezeptScreen extends StatelessWidget {
  final List<String> erkannteZutaten;
  RezeptScreen({super.key, required this.erkannteZutaten});

  final RezepteSuchen rezeptSuchen = RezepteSuchen();

  @override
  Widget build(BuildContext context) {
    final rezepten = rezeptSuchen.sucheRezept(erkannteZutaten);
    return Scaffold(
      appBar: AppBar(title: const Text('Rezeptvorschläge')),
      body: rezepten.isEmpty
          ? const Center(child: Text('Keine passenden Rezepte gefunden.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: rezepten.length,

              itemBuilder: (context, index) {
                final rezept = rezepten[index];

                final prozent = rezeptSuchen.berechneZutaten(
                  rezept,
                  erkannteZutaten,
                );
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(rezept.name),

                    subtitle: Text(
                      '${rezept.kochenZeit} Minuten · '
                      '${prozent.toStringAsFixed(0)} % Zutaten-Match',
                    ),

                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text(rezept.name),
                          content: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  'Zutaten:',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                ...rezept.zutaten.map(
                                  (ingredient) => Text('• $ingredient'),
                                ),

                                const SizedBox(height: 16),

                                const Text(
                                  'Zubereitung:',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                ...rezept.zubereitung.asMap().entries.map(
                                  (entry) =>
                                      Text('${entry.key + 1}. ${entry.value}'),
                                ),
                              ],
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Schließen'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
