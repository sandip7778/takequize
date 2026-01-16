import 'package:get/get.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class PointsController extends GetxController {
  var totalPoints = 0.0.obs;
  final _storage = const FlutterSecureStorage();

  @override
  void onInit() {
    super.onInit();
    loadPoints(); // Load points from storage when app starts
  }

  // Load points from SecureStorage
  Future<void> loadPoints() async {
    String? points = await _storage.read(key: 'total_points');
    totalPoints.value = double.tryParse(points ?? '0') ?? 0;
  }

  // Add new points
  Future<void> addPoints(double points) async {
    totalPoints.value += points;
    await _storage.write(key: 'total_points', value: totalPoints.value.toString());
  }
}
