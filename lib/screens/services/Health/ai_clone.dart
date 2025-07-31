import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:image_picker/image_picker.dart';

class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final List<Map<String, String>> _chatHistory = [];
  late final GenerativeModel _model;
  bool _isLoading = false;
  File? _image;

  @override
  void initState() {
    super.initState();
    _model = GenerativeModel(
      model: 'gemini-1.5-flash',
      apiKey: 'AIzaSyCLdYo19zOp7a4lNoagfMRnSUSr8BUGPjo',
    );
  }

  Widget _buildHighlightedText(String text) {
    final keywords = [
      'tablet',
      'symptom',
      'doctor',
      'fever',
      'pain',
      'cold',
      'cough',
      'headache',
      'consult',
      'medicine',
      'dolo',
      'paracetamol',
      'azithromycin',
      'crocin',
      'ibuprofen',
      'cetirizine',
      'vomiting',
      'diarrhea',
      'infection',
      'dose',
      'prescription',
      'antibiotic',
      'home',
      'remedy',
      'prescribed',
      'relief',
    ];

    final pattern = RegExp(r'\b\w+\b'); // Matches words only
    final spans = <TextSpan>[];

    int currentIndex = 0;

    for (final match in pattern.allMatches(text)) {
      if (match.start > currentIndex) {
        // Add non-word characters (spaces, punctuation) before this word
        spans.add(
          TextSpan(
            text: text.substring(currentIndex, match.start),
            style: const TextStyle(color: Colors.black),
          ),
        );
      }

      final word = match.group(0)!;
      final isKeyword = keywords.contains(word.toLowerCase());

      spans.add(
        TextSpan(
          text: word,
          style: TextStyle(
            fontWeight: isKeyword ? FontWeight.bold : FontWeight.normal,
            color: Colors.black,
          ),
        ),
      );

      currentIndex = match.end;
    }

    // Add any remaining text after the last match
    if (currentIndex < text.length) {
      spans.add(
        TextSpan(
          text: text.substring(currentIndex),
          style: const TextStyle(color: Colors.black),
        ),
      );
    }

    return RichText(
      text: TextSpan(children: spans, style: TextStyle(fontSize: 18)),
    );
  }

  void _sendImage() async {
    final picker = ImagePicker();
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Pick from Gallery'),
                onTap: () async {
                  Navigator.pop(context);
                  final pickedFile = await picker.pickImage(
                    source: ImageSource.gallery,
                  );
                  if (pickedFile != null) {
                    setState(() {
                      _image = File(pickedFile.path);
                    });
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Take a Photo'),
                onTap: () async {
                  Navigator.pop(context);
                  final pickedFile = await picker.pickImage(
                    source: ImageSource.camera,
                  );
                  if (pickedFile != null) {
                    setState(() {
                      _image = File(pickedFile.path);
                    });
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _sendMessage() async {
    if (_textController.text.isEmpty && _image == null) return;

    setState(() {
      _isLoading = true;
      _chatHistory.add({'role': 'user', 'text': _textController.text});
    });

    try {
      final response = await _model.generateContent([
        Content.multi([
          TextPart(
            '''You are a helpful medical assistant. Your role is to either provide recommendations based on user-described symptoms or to identify a tablet from an uploaded photo. 

If the user provides an image of a tablet, identify the tablet, state its name, and explain its use. 

If the user describes their symptoms, provide a direct and actionable recommendation. If the symptoms are mild, suggest a specific over-the-counter medication or a simple home remedy. If the symptoms are moderate or severe, strongly recommend consulting a doctor. Provide brief, simple tips for symptom relief. Do not provide a detailed diagnosis or description of the medical condition. 

Always include a disclaimer that your advice is not a substitute for professional medical consultation.''',
          ),
          TextPart(_textController.text),
          if (_image != null) DataPart('image/jpeg', _image!.readAsBytesSync()),
        ]),
      ]);

      setState(() {
        _chatHistory.add({'role': 'model', 'text': response.text ?? ''});
        _image = null;
      });
    } catch (e) {
      debugPrint('Error generating content: $e');
      setState(() {
        _chatHistory.add({
          'role': 'model',
          'text':
              'Sorry, I am having trouble connecting. Please try again later. Error: $e',
        });
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
      _textController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,

          end: Alignment.bottomRight,
          colors: [
            Colors.blue.shade100,
            Colors.blue.shade100,
            const Color.fromARGB(255, 247, 250, 199),
            //Colors.yellow.shade200
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text(
            'AI Symptoms Checker',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: _chatHistory.length,
                itemBuilder: (context, index) {
                  final message = _chatHistory[index];
                  return ListTile(
                    title: Align(
                      alignment:
                          message['role'] == 'user'
                              ? Alignment.topRight
                              : Alignment.topLeft,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black12,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: _buildHighlightedText(message['text']!),
                        ),
                      ),
                    ),
                    leading:
                        message['role'] == 'user'
                            ? const Icon(
                              Icons.person,
                              color: Colors.transparent,
                            )
                            : const Icon(Icons.smart_toy_outlined),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      decoration: InputDecoration(
                        hintText: 'Enter your symptoms...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(38),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(38),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(38),
                          borderSide: BorderSide(color: Colors.black),
                        ),
                      ),
                      onSubmitted: (value) {
                        if (value.isNotEmpty) {
                          _sendMessage();
                        }
                      },
                    ),
                  ),
                  IconButton(
                    icon:
                        _isLoading
                            ? const CircularProgressIndicator()
                            : const Icon(Icons.send),
                    onPressed: _sendMessage,
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_a_photo),
                    onPressed: _sendImage,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
