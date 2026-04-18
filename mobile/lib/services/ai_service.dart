class AIService {
  static String classify(String text) {
    text = text.toLowerCase();

    if (text.contains("help") || text.contains("injury")) return "CRITICAL";
    if (text.contains("water")) return "MEDIUM";
    return "LOW";
  }
}