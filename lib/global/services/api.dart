import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiService {
  final String _host = dotenv.env['API_HOST']!;
  String get host => _host;
}
