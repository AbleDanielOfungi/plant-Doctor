// tomato_classifier_screen.dart

import 'dart:io';
import 'package:casper/classifier/classifier.dart';
import 'package:casper/screens/disease_info.dart';
import 'package:casper/screens/login_screen.dart';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TomatoClassifierScreen extends StatefulWidget {
  const TomatoClassifierScreen({super.key});

  @override
  State<TomatoClassifierScreen> createState() => _TomatoClassifierScreenState();
}

class _TomatoClassifierScreenState extends State<TomatoClassifierScreen> {
  final TomatoClassifier classifier = TomatoClassifier();
  final FlutterTts tts = FlutterTts();
  List<Map<String, dynamic>> predictions = [];
  String result = "Select an image to classify";
  File? _imageFile;
  bool isLoading = true;
  final List<Map<String, dynamic>> history = [];

  final Map<String, Map<String, String>> diseaseDetails = {
    "leafmold": {
      "Signs":
          "Yellow spots on upper leaf surface and mold growth on lower surface.",
      "Symptoms": "Fuzzy olive-green to brown mold on underside of leaves.",
      "Remedies":
          "Use resistant varieties, improve air circulation, apply fungicides.",
      "LifeSpan": "1-2 weeks if not treated.",
    },
    "septorialeafspot": {
      "Signs": "Circular spots with dark brown margins and gray centers.",
      "Symptoms": "Premature leaf drop, poor fruit development.",
      "Remedies": "Remove infected leaves, rotate crops, use fungicides.",
      "LifeSpan": "2-3 weeks if not treated.",
    },
    "targetspot": {
      "Signs": "Brown lesions with concentric rings.",
      "Symptoms": "Lesions may coalesce and kill leaf tissue.",
      "Remedies": "Ensure good spacing, use fungicides.",
      "LifeSpan": "1-2 weeks if untreated.",
    },
    "mosaicvirus": {
      "Signs": "Mottled light and dark green areas on leaves.",
      "Symptoms": "Leaf curling, stunted growth.",
      "Remedies": "Remove infected plants, control aphids.",
      "LifeSpan": "No cure; remove plant immediately.",
    },
    "healthyleaf": {
      "Signs": "No visible signs of disease.",
      "Symptoms": "Healthy green color, normal growth.",
      "Remedies": "Maintain regular crop care.",
      "LifeSpan": "N/A",
    },
    "lateblight": {
      "Signs": "Water-soaked lesions turning brown.",
      "Symptoms": "White mold under leaves, rapid defoliation.",
      "Remedies": "Apply fungicides, remove affected plants.",
      "LifeSpan": "A few days if not treated.",
    },
    "earlyblight": {
      "Signs": "Dark spots with concentric rings.",
      "Symptoms": "Yellowing leaves, stem lesions.",
      "Remedies": "Crop rotation, fungicide sprays.",
      "LifeSpan": "1-2 weeks.",
    },
    "spidermite": {
      "Signs": "Tiny webbing under leaves.",
      "Symptoms": "Speckled yellowing leaves.",
      "Remedies": "Use insecticidal soaps or neem oil.",
      "LifeSpan": "1-2 weeks if untreated.",
    },
    "bacteriaspot": {
      "Signs": "Small, dark, water-soaked spots.",
      "Symptoms": "Lesions on fruit, leaf drop.",
      "Remedies": "Copper-based bactericides, remove infected.",
      "LifeSpan": "1-2 weeks if not managed.",
    },
    "curlvirus": {
      "Signs": "Upward leaf curling, yellowing.",
      "Symptoms": "Plant stunting, leaf thickening.",
      "Remedies": "Remove infected plants, control whiteflies.",
      "LifeSpan": "Not treatable; discard plant.",
    },
    "notatomatoeleaf": {
      "Signs": "Unrelated image.",
      "Symptoms": "N/A",
      "Remedies": "Try again with a proper tomato leaf image.",
      "LifeSpan": "N/A",
    },
  };

  @override
  void initState() {
    super.initState();
    _loadClassifier();
  }

  Future<void> _loadClassifier() async {
    await classifier.loadModel();
    setState(() => isLoading = false);
  }

  Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() => isLoading = true);
      final imageFile = File(pickedFile.path);
      final classification = await classifier.classifyImage(imageFile);

      setState(() {
        _imageFile = imageFile;
        predictions = classification;
        final top = predictions.first;
        result =
            "Prediction: ${top['class']}, Confidence: ${top['confidence']}";
        history.insert(0, {"file": imageFile, "prediction": top});
        isLoading = false;
        tts.speak(
          "${top['class']} detected with confidence ${top['confidence']}",
        );
      });
    }
  }

  void refreshPage() {
    setState(() {
      _imageFile = null;
      predictions.clear();
      result = "Select an image to classify";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tomato Disease Classifier",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DiseaseInfoScreen()),
              );
            },
            icon: const Icon(Icons.info),
          ),
          IconButton(onPressed: refreshPage, icon: const Icon(Icons.refresh)),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              if (_imageFile != null) {
                Share.shareXFiles([XFile(_imageFile!.path)], text: result);
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child:
            isLoading
                ? const Center(child: CircularProgressIndicator())
                : Column(
                  children: [
                    if (_imageFile != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          _imageFile!,
                          width: 300,
                          height: 300,
                          fit: BoxFit.cover,
                        ),
                      ),
                    const SizedBox(height: 10),
                    Text(
                      result,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: ListView.builder(
                        itemCount: predictions.length,
                        itemBuilder: (context, index) {
                          final pred = predictions[index];
                          return Card(
                            child: ListTile(
                              title: Text(pred['class']),
                              subtitle: Text(
                                "Confidence: ${pred['confidence']}",
                              ),
                              // onTap: () {},
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => pickImage(ImageSource.gallery),
                          icon: const Icon(Icons.image, color: Colors.green),
                          label: const Text(
                            "Gallery",
                            style: TextStyle(color: Colors.green),
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => pickImage(ImageSource.camera),
                          icon: const Icon(
                            Icons.camera_alt,
                            color: Colors.green,
                          ),
                          label: const Text(
                            "Camera",
                            style: TextStyle(color: Colors.green),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Divider(),
                    const Text(
                      "Prediction History",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 100,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: history.length,
                        itemBuilder: (context, index) {
                          final entry = history[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(
                                    entry['file'],
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  entry['prediction']['class'],
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     Navigator.push(
      //       context,
      //       MaterialPageRoute(
      //         builder: (context) => const PredictionHistoryScreen(),
      //       ),
      //     );
      //   },
      //   child: const Icon(Icons.history),
      //   tooltip: 'Prediction History',
      // ),
    );
  }
}
