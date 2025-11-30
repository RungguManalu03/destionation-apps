class ApiConfig {
  static const String baseUrl = 'http://103.127.98.45:8081/api';

  static const String login = '$baseUrl/login';
  static const String destinations = '$baseUrl/destinations';

  static String destinationById(int id) => '$baseUrl/destinations/$id';
}
