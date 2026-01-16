import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static final _storage = FlutterSecureStorage();

  // Add points
  static Future<void> addPoints(double points) async {
    String? current = await _storage.read(key: 'total_points');
    double total = double.tryParse(current ?? '0') ?? 0;
    total += points;
    await _storage.write(key: 'total_points', value: total.toString());
  }

  // Get points
  static Future<double> getPoints() async {
    String? current = await _storage.read(key: 'total_points');
    return double.tryParse(current ?? '0') ?? 0;
  }
}
