class JijiResponse {
  final String answerText;
  final List<String> bulletPoints;
  final List<JijiResource> resources;

  JijiResponse({
    required this.answerText,
    required this.bulletPoints,
    required this.resources,
  });
}

class JijiResource {
  final String title;
  final String subtext;
  final String type; // 'Open' or 'Watch'
  final String url; // For future use, mocked now

  JijiResource({
    required this.title,
    required this.subtext,
    required this.type,
    required this.url,
  });
}
