import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import 'api_exception.dart';
class AppHttpClient {
  const AppHttpClient({http.Client? client}) : _client = client ?? const _DefaultClient();

  final http.Client _client;
  Future<Map<String, dynamic>> get(String url) async {
    try {
      final response = await _client.get(Uri.parse(url));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException(
          message: 'Unexpected status code',
          statusCode: response.statusCode,
        );
      }

      return jsonDecode(response.body) as Map<String, dynamic>;
    } on ApiException {
      rethrow;
    } on SocketException catch (e) {
      throw ApiException(message: 'No internet connection: ${e.message}');
    } on FormatException catch (e) {
      throw ApiException(message: 'Invalid response format: ${e.message}');
    }
  }
}
class _DefaultClient implements http.Client {
  const _DefaultClient();

  http.Client get _inner => http.Client();

  @override
  Future<http.Response> get(Uri url, {Map<String, String>? headers}) =>
      _inner.get(url, headers: headers);

  @override
  Future<http.Response> post(Uri url, {Map<String, String>? headers, Object? body, Encoding? encoding}) =>
      _inner.post(url, headers: headers, body: body, encoding: encoding);

  @override
  Future<http.Response> put(Uri url, {Map<String, String>? headers, Object? body, Encoding? encoding}) =>
      _inner.put(url, headers: headers, body: body, encoding: encoding);

  @override
  Future<http.Response> patch(Uri url, {Map<String, String>? headers, Object? body, Encoding? encoding}) =>
      _inner.patch(url, headers: headers, body: body, encoding: encoding);

  @override
  Future<http.Response> delete(Uri url, {Map<String, String>? headers, Object? body, Encoding? encoding}) =>
      _inner.delete(url, headers: headers, body: body, encoding: encoding);

  @override
  Future<http.Response> head(Uri url, {Map<String, String>? headers}) =>
      _inner.head(url, headers: headers);

  @override
  Future<String> read(Uri url, {Map<String, String>? headers}) =>
      _inner.read(url, headers: headers);

  @override
  Future<Uint8List> readBytes(Uri url, {Map<String, String>? headers}) =>
      _inner.readBytes(url, headers: headers);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) =>
      _inner.send(request);

  @override
  void close() => _inner.close();
}
