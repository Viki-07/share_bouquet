class AppConstants {
  // App Info
  static const String appName = 'ShareBouquet';
  static const String appTagline = 'Send Love, Share Joy 💐';

  // Flower Types
  static const List<String> flowerTypes = [
    'Rose',
    'Lily',
    'Sunflower',
    'Tulip',
    'Orchid',
    'Carnation',
    'Daisy',
    'Hydrangea',
  ];

  // Flower Colors
  static const List<String> flowerColors = [
    'Red',
    'Pink',
    'White',
    'Yellow',
    'Purple',
    'Orange',
    'Blue',
    'Mixed',
  ];

  // Wrapping Styles
  static const List<String> wrappingStyles = [
    'Classic Paper',
    'Transparent Cellophane',
    'Rustic Burlap',
    'Premium Silk',
    'Modern Minimalist',
    'Vintage Newspaper',
    'Eco-Friendly Kraft',
    'Luxury Velvet',
  ];

  // Ribbon Types
  static const List<String> ribbonTypes = [
    'Satin Bow',
    'Silk Ribbon',
    'Twine Rustic',
    'Velvet Luxury',
    'Glitter Sparkle',
    'Lace Vintage',
    'None',
  ];

  // Bouquet Occasions/Themes
  static const List<String> bouquetThemes = [
    'Romantic',
    'Sorry',
    'Congratulations',
    'Birthday',
    'Anniversary',
    'Thank You',
    'Get Well Soon',
    'Sympathy',
    'Just Because',
    'Best Friend Vibes',
  ];

  // Music Options
  static const List<Map<String, String>> musicOptions = [
    {'name': 'Romantic Piano', 'file': 'romantic_piano.mp3'},
    {'name': 'Happy Birthday', 'file': 'happy_birthday.mp3'},
    {'name': 'Love Theme', 'file': 'love_theme.mp3'},
    {'name': 'Peaceful Melody', 'file': 'peaceful.mp3'},
    {'name': 'Celebration', 'file': 'celebration.mp3'},
    {'name': 'None', 'file': ''},
  ];

  // Animation Types
  static const List<String> animationTypes = [
    'Falling Petals',
    'Confetti Burst',
    'Sparkles',
    'Heart Float',
    'Butterfly',
    'None',
  ];

  // Stickers/Emojis
  static const List<String> stickerEmojis = [
    '❤️',
    '💕',
    '💖',
    '💗',
    '💓',
    '💝',
    '💘',
    '🌹',
    '🌺',
    '🌸',
    '🌼',
    '🌻',
    '🌷',
    '💐',
    '🎂',
    '🎁',
    '🎉',
    '🎊',
    '🎈',
    '✨',
    '⭐',
    '😊',
    '😍',
    '🥰',
    '😘',
    '🤗',
    '👏',
    '🙏',
  ];

  // Storage Keys
  static const String keySavedBouquets = 'saved_bouquets';
  static const String keyReceivedBouquets = 'received_bouquets';
  static const String keyUserName = 'user_name';
  static const String keyUserEmail = 'user_email';

  // API Endpoints (placeholder for future backend)
  static const String baseUrl = 'https://api.sharebouquet.com';
  static const String endpointShare = '/api/share';
  static const String endpointRetrieve = '/api/retrieve';

  // Limits
  static const int maxFlowersInBouquet = 50;
  static const int maxMessageLength = 500;
  static const int maxVoiceRecordingSeconds = 60;
  static const int maxBouquetsPerUser = 100;

  // URLs
  static const String termsOfServiceUrl = 'https://sharebouquet.com/terms';
  static const String privacyPolicyUrl = 'https://sharebouquet.com/privacy';
  static const String supportEmail = 'support@sharebouquet.com';
}
