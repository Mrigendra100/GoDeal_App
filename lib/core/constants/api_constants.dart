class ApiConstants {
  // Base URLs
  static const String devBaseUrl = 'http://10.0.2.2:4001/api';
  static const String prodBaseUrl = 'https://your-domain.com/api';

  // Use dev URL by default (change for production)
  static const String baseUrl = devBaseUrl;

  // Authentication endpoints
  static const String register = '/auth/register';
  static const String login = '/auth/login';
  static const String getMe = '/auth/me';

  // Subscription endpoints
  static const String getPlans = '/subscriptions/plans';
  static const String subscribe = '/subscriptions/subscribe';
  static const String getMySubscription = '/subscriptions/me';

  // Listing endpoints
  static const String listings = '/listings';
  static const String allListings = '/listings/all';
  static const String myListings = '/listings/my-listings';
  static const String categories = '/listings/categories';

  // Helper to build category-specific endpoints
  static String categoryById(String id) => '$categories/$id';
  static String categoryListings(String id) => '$categories/$id/listings';

  // Interest endpoints
  static const String interests = '/interests';
  static const String receivedInterests = '/interests/received';
  static const String sentInterests = '/interests/sent';

  // Storage keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userIdKey = 'user_id';
  static const String themeKey = 'theme_mode';
}
