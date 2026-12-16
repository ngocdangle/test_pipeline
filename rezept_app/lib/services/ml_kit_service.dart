import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';

class MlKitService{
  final ImageLabeler imageLabeler = ImageLabeler(options: ImageLabelerOptions(confidenceThreshold: 0.4));

  //ImageLabeler erstellt das Bilderkennungsmodell

  //Bild analyse 
  Future<List<ImageLabel>> erkennen(String imgPath) async{
    //lädt das ausgewählte Bild
    final inputImage = InputImage.fromFilePath(imgPath);
    //übergibt das bild an ML Kit
    final labels = await imageLabeler.processImage(inputImage);
    //gibt name und erkennungswahrscheinlichkeit zwischen 0-1 zurück
    return labels;
  }

  //resourcen freigeben
  void dispose(){
    imageLabeler.close();
  }

}