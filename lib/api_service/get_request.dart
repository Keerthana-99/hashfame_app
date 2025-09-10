import 'package:http/http.dart' as http;


Future<http.Response> getRequest({
  required String url,
  Map<String, String>? headers,
}) async {
  try {
    final response = await http.get(Uri.parse(url), headers: headers);
    if (response.statusCode == 200) {
      return response;
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Error during GET request: $e');
  }
}
