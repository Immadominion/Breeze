import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Environment configuration manager
class EnvConfig {
  EnvConfig._();

  static Future<void> init() async {
    await dotenv.load(fileName: '.env');
  }

  // App Environment
  static String get environment => dotenv.env['ENVIRONMENT'] ?? 'development';
  static bool get isDevelopment => environment == 'development';
  static bool get isProduction => environment == 'production';

  // API Configuration
  static String get apiBaseUrl =>
      dotenv.env['API_BASE_URL'] ?? 'https://dev-api.breeze.dev';
  static String get websocketUrl =>
      dotenv.env['WEBSOCKET_URL'] ?? 'wss://dev-ws.breeze.dev';

  // Authentication
  static String get googleClientId => dotenv.env['GOOGLE_CLIENT_ID'] ?? '';
  static String get twitterClientId => dotenv.env['TWITTER_CLIENT_ID'] ?? '';
  static String get twitterClientSecret =>
      dotenv.env['TWITTER_CLIENT_SECRET'] ?? '';

  // Blockchain Configuration
  static String get ethereumRpcUrl => dotenv.env['ETHEREUM_RPC_URL'] ?? '';
  static String get polygonRpcUrl => dotenv.env['POLYGON_RPC_URL'] ?? '';
  static String get usdcContractAddress =>
      dotenv.env['USDC_CONTRACT_ADDRESS'] ?? '';

  // Security
  static String get encryptionKey => dotenv.env['ENCRYPTION_KEY'] ?? '';
  static String get jwtSecret => dotenv.env['JWT_SECRET'] ?? '';

  // Firebase
  static String get firebaseProjectId =>
      dotenv.env['FIREBASE_PROJECT_ID'] ?? '';
  static String get firebaseApiKey => dotenv.env['FIREBASE_API_KEY'] ?? '';
  static String get firebaseMessagingSenderId =>
      dotenv.env['FIREBASE_MESSAGING_SENDER_ID'] ?? '';

  // Development/Debug
  static bool get debugMode =>
      dotenv.env['DEBUG_MODE']?.toLowerCase() == 'true';
  static String get logLevel => dotenv.env['LOG_LEVEL'] ?? 'info';
}
