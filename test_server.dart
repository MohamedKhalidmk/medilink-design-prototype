import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  print('=== Testing Flask Server Connection ===');

  // Test localhost first
  print('\nTesting localhost (127.0.0.1):');
  try {
    var response = await http.post(
      Uri.parse('http://127.0.0.1:6000/chat'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'message': 'test'}),
    );
    print('Status code: ${response.statusCode}');
    print('Response body: ${response.body}');
  } catch (e) {
    print('Error connecting to localhost: $e');
  }

  // Test local network IP
  print('\nTesting local network IP (192.168.1.7):');
  try {
    var response = await http.post(
      Uri.parse('http://192.168.1.7:6000/chat'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'message': 'test'}),
    );
    print('Status code: ${response.statusCode}');
    print('Response body: ${response.body}');
  } catch (e) {
    print('Error connecting to local network IP: $e');
  }
}
