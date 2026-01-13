import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/jiji_response.dart';

class GroqService {
  // Use --dart-define=GROQ_API_KEY=your_key_here to set this, or fallback to the provided key
  static const String _apiKey = String.fromEnvironment(
    'GROQ_API_KEY',
    defaultValue: 'your_secret_key_here',
  );
  static const String _baseUrl =
      'https://api.groq.com/openai/v1/chat/completions';

  Future<JijiResponse> fetchResponse(String query) async {
    // If no key is provided, or for "Explain RAG" usage to ensure exact match to requirement style if desired,
    // but the requirement says "If GROQ_API_KEY exists: call GroqService... If no key: return mocked response".

    if (_apiKey.isNotEmpty) {
      try {
        final response = await http.post(
          Uri.parse(_baseUrl),
          headers: {
            'Authorization': 'Bearer $_apiKey',
            'Content-Type': 'application/json',
          },
          body: jsonEncode({
            "model": "llama-3.3-70b-versatile", // or another available model
            "messages": [
              {
                "role": "system",
                "content":
                    "You are Jiji, an AI learning companion. Explain the concept clearly and concisely. Provide the answer in JSON format with fields: 'answerVal' (string paragraph), 'bullets' (list of 3 strings), and 'resources' (list of 2 objects, each with 'title' and 'type' where type is 'Open' or 'Watch'). Do not include markdown formatting in the JSON output, just raw text."
              },
              {"role": "user", "content": query}
            ],
            "response_format": {"type": "json_object"}
          }),
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          final content = data['choices'][0]['message']['content'];
          final jsonContent = jsonDecode(content);

          List<JijiResource> resources = [];
          if (jsonContent['resources'] != null) {
            resources = (jsonContent['resources'] as List).map((r) {
              return JijiResource(
                title: r['title'] ?? "Resource",
                subtext: r['type'] == 'Watch'
                    ? "YouTube Video"
                    : "PowerPoint Presentation",
                type: r['type'] ?? "Open",
                url: "mock_url",
              );
            }).toList();
          }

          if (resources.isEmpty) {
            resources = _getMockResources();
          }

          return JijiResponse(
            answerText: jsonContent['answerVal'] ??
                "Here is the explanation you requested.",
            bulletPoints: List<String>.from(jsonContent['bullets'] ??
                ["Key point 1", "Key point 2", "Key point 3"]),
            resources: resources,
          );
        }
      } catch (e) {
        // Fallback or Show Error
        print("API Error: $e");
        // For debugging purposes, let's show the error to the user
        return JijiResponse(
          answerText:
              "Failed to connect to AI: $e\n\nIf you are on Web, this is likely a CORS issue. Please run on Android Emulator/Mobile.",
          bulletPoints: [
            "Check internet",
            "Check API Key",
            "Use Mobile/Emulator"
          ],
          resources: [],
        );
      }
    }

    // Default / Mocked Response (Fallback)
    // Simulating delay for realism in mock mode
    await Future.delayed(const Duration(seconds: 1));

    if (query.toLowerCase().contains("rag")) {
      return JijiResponse(
        answerText:
            "Retrieval-Augmented Generation (RAG) combines search with large language models to improve the accuracy of generated answers by providing relevant information from external data sources.",
        bulletPoints: [
          "Retrieves data from external sources",
          "Uses a language model to generate answers using this data",
          "Enhances the accuracy of responses",
        ],
        resources: _getMockResources(),
      );
    } else {
      return JijiResponse(
        answerText:
            "I can explain complex topics for you. Try asking about 'RAG' to see a detailed example!",
        bulletPoints: [
          "Ask questions freely",
          "Get clear headers and points",
          "Learn with Jiji"
        ],
        resources: [],
      );
    }
  }

  List<JijiResource> _getMockResources() {
    return [
      JijiResource(
        title: "Presentation on RAG",
        subtext: "PowerPoint Presentation",
        type: "Open",
        url: "pptx_placeholder",
      ),
      JijiResource(
        title: "What is RAG? Retrieval-Augmentd...",
        subtext: "YouTube Video",
        type: "Watch",
        url: "youtube_placeholder",
      ),
    ];
  }
}
