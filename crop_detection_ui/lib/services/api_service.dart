import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';

// Global variable to store detection results
List<Map<String, dynamic>> globalDetectionResults = [];

// API Service for crop disease detection
class CropDiseaseApiService {
  static const String _baseUrl = 'https://api.example.com'; // Replace with actual API URL

  // Example endpoint for disease detection
  static const String _detectDiseaseEndpoint = '/detect-disease';

  // Mock response for demonstration
  static Future<List<Map<String, dynamic>>> detectDisease(File imageFile) async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 2));

    // Mock response - replace with actual API call
    return [
      {
        'disease': 'Leaf Blight',
        'confidence': 0.85,
        'description': 'Fungal disease affecting leaves',
        'treatment': 'Apply fungicide and improve air circulation',
      },
      {
        'disease': 'Powdery Mildew',
        'confidence': 0.72,
        'description': 'White powdery coating on leaves',
        'treatment': 'Use sulfur-based fungicide',
      },
      {
        'disease': 'Healthy',
        'confidence': 0.15,
        'description': 'No disease detected',
        'treatment': 'Continue good farming practices',
      },
    ];

    // Uncomment below for actual API call when backend is ready
    /*
    try {
      var request = http.MultipartRequest('POST', Uri.parse(_baseUrl + _detectDiseaseEndpoint));
      request.files.add(await http.MultipartFile.fromPath('image', imageFile.path));

      var response = await request.send();
      var responseData = await response.stream.toBytes();
      var responseString = String.fromCharCodes(responseData);

      if (response.statusCode == 200) {
        List<dynamic> jsonResponse = json.decode(responseString);
        return jsonResponse.map((item) => item as Map<String, dynamic>).toList();
      } else {
        throw Exception('Failed to detect disease: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error calling API: $e');
    }
    */
  }
}