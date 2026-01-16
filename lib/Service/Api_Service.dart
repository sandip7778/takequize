import 'dart:io';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
class ApiService extends GetxService {

  Future<Map<String, dynamic>> getApiData(url) async {
    final response = await http.get(
        Uri.parse('$url'),
      headers: {
        'Accept': 'application/json',  // Set the Accept header to application/json
      },
    );
    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      return jsonData;
    } else {
      throw Exception('Failed to load data');
    }
  }
  Future<Map<String, dynamic>> postApi(dynamic data, String apiUrl) async {
    final url = Uri.parse(apiUrl);  // Replace with your actual URL
    try {
      final headers = {
        'Accept': 'application/json',
      };
      final response = await http.post(
        url,
        headers: headers,
        body: data,
      );

      // Decode response body
      final Map<String, dynamic> responseBody = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // Handle successful response
        print(responseBody);
        return {'status': 'success', 'responses': responseBody};// Return the full response
      } else {
        // Handle HTTP error codes
        print('HTTP Error: Status code ${response.statusCode}');
        return  {'status': 'error', 'responses': responseBody};
      }
    } catch (e) {
      // Handle exceptions during HTTP request
      print('Exception occurred: $e');
      return {'status': 'error', 'message': 'Exception occurred: $e'};
    }
  }


}
