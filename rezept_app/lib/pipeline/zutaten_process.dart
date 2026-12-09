import '../models/zutaten_erkennung.dart';

class ZutatenProcess {

  List<ZutatenErkennung> process (List<ZutatenErkennung> zutaten){
    //nur ab 60% der Erkennung behalten
    final filter = zutaten.where((item) => item.sicherheit >= 0.60).toList();

    //doppelte Zutaten entfernen
    final unique = <String, ZutatenErkennung>{};
    for (final item in filter){
      unique.putIfAbsent(item.name, () => item);
    }

    return unique.values.toList();
  }
}