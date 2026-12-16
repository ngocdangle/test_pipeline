import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/zutaten_erkennung.dart';
import '../pipeline/bild_process.dart';
import '../pipeline/zutaten_process.dart';
import '../services/lebensmittel_erkennen.dart';
import 'rezept_screen.dart';

import '../services/ml_kit_service.dart';

class ScannerScreen extends StatefulWidget{
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen>{
  final ImagePicker _picker = ImagePicker();
  final LebensmittelErkennen _lebensmittelErkennen = LebensmittelErkennen();
  final BildProcess _bildProcess = BildProcess();
  final ZutatenProcess _zutatenProcess = ZutatenProcess();
  Uint8List? _imageBytes;
  List<ZutatenErkennung> _zutaten = [];
  bool isGeladen = false;

  //ML KIT 
  final MlKitService mlKitService = MlKitService();
  String? _imagePath;

  //Bild aus dem Kamera/Galerie auswählen
  Future<void> bildWaehlen(ImageSource source) async{
    final XFile? image =  await _picker.pickImage(
      source: source,
      imageQuality: 85,
      maxWidth: 1280);

    if(image == null) return;

    final bytes = await image.readAsBytes();
    if (!mounted) return;
    setState(() {
      _imageBytes = bytes;
      _imagePath = image.path; //MLKit lädt das bild direkt üner seinen dateipfad
      _zutaten = [];
    });
  }

  //Scannen starten
  /* wird durch ML Kit ersetzt
  Future<void> scanImage() async {
    final imageBytes = _imageBytes;
    if (imageBytes == null) return;
    setState(() {
      isGeladen = true;
      _zutaten = [];
    });

    try{
      //bild vorbereiten
      final bildVorbereitung = await _bildProcess.process(imageBytes);
      //KI Bilderkennung
      /*final erkennen = await _lebensmittelErkennen.erkennen(bildVorbereitung);*/
      final erkennen = await mlKitService.erkennen(_imagePath!);
      //Zutaten verarbeiten
      final result = _zutatenProcess.process(erkennen);

      setState(() {
        _zutaten = result;
      });
    } catch(e){
      if(!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Fehler: $e')),
      );
    } finally {
      if(mounted){
        setState(() {
          isGeladen = false;
        });
      }
    }
  }
  */
  Future<void> scanImage() async {
    final imagePath = _imagePath;
    if(imagePath == null) return;

     setState(() {
      isGeladen = true;
      _zutaten = [];
    });
    try{
      final labels = await mlKitService.erkennen(imagePath);
      for (final label in labels) {
        print(
          'Erkannt: ${label.label} | '
          'Sicherheit: ${(label.confidence * 100).toStringAsFixed(1)}%'
        );
      }
    }catch(e){
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Fehler: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
        isGeladen = false;
      });
      }
    }
  }

  //nach dem verlassen des screen - service
  @override
  void dispose() {
    mlKitService.dispose();
    super.dispose();
  }

  void rezepteAnzeigen() {
    final zutatenNamen = _zutaten
      .map((zutat) => zutat.name)
      .toList();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RezeptScreen(
        erkannteZutaten: zutatenNamen,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kühlschrank Scanner'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Lade ein Foto hoch und lass die KI '
              'deine Zutaten erkennen.',
            ),
            const SizedBox(height: 24),

            //Bildvorschau
            Container(
              height: 230,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(16)),
              clipBehavior: Clip.antiAlias,
              child: _imageBytes == null ? const Center(
                child: Icon(Icons.add_a_photo_outlined, 
                size: 60, 
                color: Colors.grey),
              ) : 
              Image.memory(_imageBytes!, fit: BoxFit.cover)
            ),
            const SizedBox(height: 16),

            //Kamera und Galerie
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => bildWaehlen(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Kamera'),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => bildWaehlen(ImageSource.gallery),
                    icon: const Icon(Icons.photo),
                    label: const Text('Galerie'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            //Scan starten
            FilledButton.icon(
              onPressed: _imageBytes == null || isGeladen ? null : scanImage,
              icon: const Icon(Icons.document_scanner),
              label: Text(
                isGeladen ? "Bild analysieren..." : "Zutaten erkennen"
              )
            ),
            const SizedBox(height: 28),

            //Ladeanimation
            if(isGeladen)
              const Center(child: CircularProgressIndicator(),),
            //Ergebniss anzeigen
            if(_zutaten.isNotEmpty) ...[
              const Text (
                "Erkannte Zutaten",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),
              ),
              const SizedBox(height: 16),

              FilledButton.icon(
                onPressed: rezepteAnzeigen,
                icon: const Icon(Icons.restaurant_menu),
                label: const Text('Rezepte finden'),
              ),
              
              const SizedBox(height: 12),

              ..._zutaten.map((zutaten) {
                return Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),
                    title: Text(zutaten.name),
                    trailing: Text(
                      '${(zutaten.sicherheit * 100).toStringAsFixed(0)}%',
                    ),
                  ),
                );
              }),
            ]
        ])
      )
    );
  }
}