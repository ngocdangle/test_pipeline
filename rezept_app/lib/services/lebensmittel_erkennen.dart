import 'dart:typed_data';

import '../models/zutaten_erkennung.dart';
class LebensmittelErkennen {
  Future<List<ZutatenErkennung>> erkennen(Uint8List image) async {
    await Future.delayed(
      const Duration(seconds: 2)
    );

    return [
      ZutatenErkennung(name: 'Ei', sicherheit: 0.98),
      ZutatenErkennung(name: 'Milch', sicherheit: 0.91),
      ZutatenErkennung(name: 'Banane', sicherheit: 0.80),
      ZutatenErkennung(name: 'Käse', sicherheit: 0.5),
      ZutatenErkennung(name: 'Tomaten', sicherheit: 0.7),
    ];
  }
}