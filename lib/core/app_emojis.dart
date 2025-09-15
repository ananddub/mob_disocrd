class AppEmojis {
  static const String basePath = 'assets/emojis/';
  
  // Common emojis (sample from Discord's collection)
  static const String smile = '${basePath}emoji-1f642.png';
  static const String heart = '${basePath}emoji-2764-fe0f.png';
  static const String thumbsUp = '${basePath}emoji-1f44d.png';
  static const String fire = '${basePath}emoji-1f525.png';
  static const String crying = '${basePath}emoji-1f622.png';
  static const String laughing = '${basePath}emoji-1f602.png';
  static const String thinking = '${basePath}emoji-1f914.png';
  static const String wave = '${basePath}emoji-1f44b.png';
  
  // Get emoji by unicode
  static String getEmoji(String unicode) => '${basePath}emoji-$unicode.png';
}
