class AppContants {
  static const String baseUrl = 'https://myclan.group/app/endpoints';
  static const String login = '$baseUrl/loginUsers';
  static const String register = '$baseUrl/registerUser';
  static const String createClan = '$baseUrl/createClans';
  static const String startClan = '$baseUrl/startClan';
  static const String endClan = '$baseUrl/cancelClan';
  static const String getClanListType = '$baseUrl/fetchThrifts';
  static const String getMyClanList = '$baseUrl/fetchMyClans';

  static const int timeoutDuration = 30; // in seconds
  static const String defaultLanguage = 'en';
}
