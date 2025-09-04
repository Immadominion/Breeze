/// App-wide constants
class AppConstants {
  AppConstants._();

  // App Information
  static const String appName = 'Breeze';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Spray money digitally';

  // API Endpoints
  static const String apiVersion = 'v1';

  // Wallet & Crypto
  static const String defaultCurrency = 'USDC';
  static const double minSprayAmount = 1.0;
  static const double maxSprayAmount = 10000.0;
  static const List<double> quickSprayAmounts = [10, 25, 50, 100];

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double defaultRadius = 12.0;
  static const double cardRadius = 16.0;
  static const double bottomSheetRadius = 20.0;

  // Error Messages
  static const String genericError = 'Something went wrong. Please try again.';
  static const String networkError =
      'Network connection error. Please check your internet.';
  static const String authError =
      'Authentication failed. Please sign in again.';
  static const String insufficientFunds =
      'Insufficient funds for this transaction.';

  // Success Messages
  static const String spraySuccess = 'Money sprayed successfully!';
  static const String receiveSuccess = 'Money received successfully!';
  static const String authSuccess = 'Signed in successfully!';

  // WebSocket Events
  static const String wsConnect = 'connect';
  static const String wsDisconnect = 'disconnect';
  static const String wsSprayReceived = 'spray_received';
  static const String wsSprayStatus = 'spray_status';
  static const String wsBalanceUpdate = 'balance_update';

  // Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String walletAddressKey = 'wallet_address';
  static const String biometricEnabledKey = 'biometric_enabled';

  // Regular Expressions
  static const String emailPattern =
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  static const String walletAddressPattern = r'^0x[a-fA-F0-9]{40}$';
  static const String usernamePattern = r'^@[a-zA-Z0-9_]+$';

  // Limits
  static const int maxUsernameLength = 20;
  static const int maxBioLength = 150;
  static const int maxTransactionHistory = 100;

  // Timeouts
  static const Duration httpTimeout = Duration(seconds: 30);
  static const Duration websocketTimeout = Duration(seconds: 10);
  static const Duration splashDuration = Duration(seconds: 2);
}
