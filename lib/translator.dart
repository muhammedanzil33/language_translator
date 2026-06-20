import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:translator/translator.dart';
import 'package:animate_do/animate_do.dart'; // ✅ For smooth animations (add in pubspec.yaml)

class Translator extends StatefulWidget {
  const Translator({super.key});

  @override
  State<Translator> createState() => _TranslatorState();
}

class _TranslatorState extends State<Translator> {
  TextEditingController translatorController = TextEditingController();
  final GoogleTranslator googleTranslator = GoogleTranslator();
  final FlutterTts flutterTts = FlutterTts();

  String translatedText = "";
  String fromLanguage = "en";
  String toLanguage = "hi";

  final Map<String, String> languages = {
    "English": "en",
    "Hindi": "hi",
    "Spanish": "es",
    "French": "fr",
    "German": "de",
    "Chinese": "zh-cn",
    "Japanese": "ja",
    "Russian": "ru",
    "Italian": "it",
    "Portuguese": "pt",
    "Arabic": "ar",
    "Bengali": "bn",
    "Korean": "ko",
    "Turkish": "tr",
    "Vietnamese": "vi",
    "Urdu": "ur",
    "Malayalam": "ml",
    "Tamil": "ta",
    "Telugu": "te",
  };

  Future<void> translate() async {
    if (translatorController.text.isEmpty) return;
    var translation = await googleTranslator.translate(
      translatorController.text,
      from: fromLanguage,
      to: toLanguage,
    );
    setState(() {
      translatedText = translation.text;
    });
  }

  Future<void> voice() async {
    if (translatedText.isNotEmpty) {
      await flutterTts.setLanguage(toLanguage);
      await flutterTts.speak(translatedText);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff8360c3), Color(0xff2ebf91)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: FadeInUp(
              duration: const Duration(milliseconds: 600),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    "🌍 Smart Translator",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      shadows: [
                        Shadow(
                          offset: Offset(2, 2),
                          blurRadius: 4,
                          color: Colors.black26,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Input Card
                  BounceInDown(
                    duration: const Duration(milliseconds: 700),
                    child: Card(
                      elevation: 10,
                      shadowColor: Colors.black38,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      color: Colors.white.withOpacity(0.95),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            TextField(maxLines: 6,
                              controller: translatorController,
                              style: const TextStyle(fontSize: 16),
                              decoration: InputDecoration(
                                hintText: "Enter text to translate...",
                                prefixIcon: const Icon(Icons.translate_outlined),
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Dropdown Row
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.purple.shade100,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: DropdownButton<String>(
                                      value: fromLanguage,
                                      isExpanded: true,
                                      underline: const SizedBox(),
                                      dropdownColor: Colors.white,
                                      icon: const Icon(Icons.arrow_drop_down),
                                      items: languages.entries.map((entry) {
                                        return DropdownMenuItem(
                                          value: entry.value,
                                          child: Text(entry.key),
                                        );
                                      }).toList(),
                                      onChanged: (value) {
                                        setState(() => fromLanguage = value!);
                                      },
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 15),
                                const Icon(Icons.swap_horiz, color: Colors.purpleAccent, size: 30),
                                const SizedBox(width: 15),
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.blue.shade100,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: DropdownButton<String>(
                                      value: toLanguage,
                                      isExpanded: true,
                                      underline: const SizedBox(),
                                      dropdownColor: Colors.white,
                                      icon: const Icon(Icons.arrow_drop_down),
                                      items: languages.entries.map((entry) {
                                        return DropdownMenuItem(
                                          value: entry.value,
                                          child: Text(entry.key),
                                        );
                                      }).toList(),
                                      onChanged: (value) {
                                        setState(() => toLanguage = value!);
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 25),

                            // Translate Button
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                                backgroundColor: Colors.deepPurple,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                elevation: 6,
                              ),
                              onPressed: translate,
                              icon: const Icon(Icons.g_translate, color: Colors.white),
                              label: const Text(
                                "Translate",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Output Card
                  if (translatedText.isNotEmpty)
                    ZoomIn(
                      duration: const Duration(milliseconds: 600),
                      child: Card(
                        elevation: 10,
                        shadowColor: Colors.black45,
                        color: Colors.white.withOpacity(0.95),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "🔊 Translated Text:",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                translatedText,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Align(
                                alignment: Alignment.centerRight,
                                child: IconButton(
                                  onPressed: voice,
                                  icon: const Icon(Icons.volume_up_rounded,
                                      color: Colors.deepPurple, size: 30),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
