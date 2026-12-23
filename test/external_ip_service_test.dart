import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:andoconn/connectivity/external_ip_service.dart';
import 'package:flutter_test/flutter_test.dart';

typedef _FakeHttpHandler = _FakeHttpResponse Function(
  Uri uri,
  Map<String, String> headers,
);

class _FakeHttpResponse {
  const _FakeHttpResponse({
    this.statusCode = HttpStatus.ok,
    this.body = '{}',
    this.error,
  });

  final int statusCode;
  final String body;
  final Object? error;
}

class _FakeHttpOverrides extends HttpOverrides {
  _FakeHttpOverrides(this.handler);

  final _FakeHttpHandler handler;
  final List<_FakeHttpClient> clients = <_FakeHttpClient>[];

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    final _FakeHttpClient client = _FakeHttpClient(handler);
    clients.add(client);
    return client;
  }
}

class _FakeHttpHeaders implements HttpHeaders {
  final Map<String, String> values = <String, String>{};

  @override
  void set(String name, Object value, {bool preserveHeaderCase = false}) {
    values[name.toLowerCase()] = value.toString();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) {
    return super.noSuchMethod(invocation);
  }
}

class _FakeHttpClient implements HttpClient {
  _FakeHttpClient(this.handler);

  final _FakeHttpHandler handler;
  final List<Uri> requestedUris = <Uri>[];

  @override
  Duration? connectionTimeout;

  @override
  Future<HttpClientRequest> getUrl(Uri url) async {
    requestedUris.add(url);
    return _FakeHttpClientRequest(url, handler);
  }

  @override
  void close({bool force = false}) {}

  @override
  dynamic noSuchMethod(Invocation invocation) {
    return super.noSuchMethod(invocation);
  }
}

class _FakeHttpClientRequest implements HttpClientRequest {
  _FakeHttpClientRequest(this.uri, this.handler);

  @override
  final Uri uri;
  final _FakeHttpHandler handler;
  final _FakeHttpHeaders _headers = _FakeHttpHeaders();

  @override
  HttpHeaders get headers => _headers;

  @override
  Future<HttpClientResponse> close() async {
    final _FakeHttpResponse response = handler(uri, _headers.values);
    final Object? error = response.error;
    if (error != null) {
      throw error;
    }
    return _FakeHttpClientResponse(response);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) {
    return super.noSuchMethod(invocation);
  }
}

class _FakeHttpClientResponse extends Stream<List<int>>
    implements HttpClientResponse {
  _FakeHttpClientResponse(_FakeHttpResponse response)
    : statusCode = response.statusCode,
      _bytes = utf8.encode(response.body);

  @override
  final int statusCode;
  final List<int> _bytes;

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int> event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    return Stream<List<int>>.value(_bytes).listen(
      onData,
      onError: onError,
      onDone: onDone,
      cancelOnError: cancelOnError,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) {
    return super.noSuchMethod(invocation);
  }
}

/// Runs the real service while replacing only Dart's low-level HTTP client.
Future<ExternalIpLookupResult> _lookupWith(
  _FakeHttpHandler handler, {
  List<_FakeHttpClient>? observedClients,
}) {
  final _FakeHttpOverrides overrides = _FakeHttpOverrides(handler);
  return HttpOverrides.runZoned<Future<ExternalIpLookupResult>>(
    () => const ExternalIpService().lookup(),
    createHttpClient: (SecurityContext? context) {
      final HttpClient client = overrides.createHttpClient(context);
      observedClients?.add(client as _FakeHttpClient);
      return client;
    },
  );
}

_FakeHttpResponse _jsonIp(String address) {
  return _FakeHttpResponse(body: jsonEncode(<String, String>{'ip': address}));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const String ipv4Endpoint = 'https://api.ipify.org?format=json';
  const String ipv6Endpoint = 'https://api6.ipify.org?format=json';

  test(
    'queries the fixed IPv4 and IPv6 endpoints and returns both addresses',
    () async {
      final List<_FakeHttpClient> clients = <_FakeHttpClient>[];
      final Map<String, String> acceptHeaders = <String, String>{};

      final ExternalIpLookupResult result = await _lookupWith((
        Uri uri,
        Map<String, String> headers,
      ) {
        acceptHeaders[uri.toString()] =
            headers[HttpHeaders.acceptHeader.toLowerCase()] ?? '';
        return switch (uri.toString()) {
          ipv4Endpoint => _jsonIp('203.0.113.10'),
          ipv6Endpoint => _jsonIp('2001:db8::10'),
          _ => const _FakeHttpResponse(statusCode: HttpStatus.notFound),
        };
      }, observedClients: clients);

      expect(result.ipv4Address, '203.0.113.10');
      expect(result.ipv6Address, '2001:db8::10');
      expect(result.ipv4Failed, isFalse);
      expect(result.ipv6Failed, isFalse);

      final List<String> requestedUris = clients
          .expand((_FakeHttpClient client) => client.requestedUris)
          .map((Uri uri) => uri.toString())
          .toList(growable: false);
      expect(
        requestedUris,
        unorderedEquals(<String>[ipv4Endpoint, ipv6Endpoint]),
      );
      expect(acceptHeaders[ipv4Endpoint], 'application/json');
      expect(acceptHeaders[ipv6Endpoint], 'application/json');
    },
  );

  test('keeps IPv4 when the IPv6 endpoint fails', () async {
    final ExternalIpLookupResult result = await _lookupWith((
      Uri uri,
      Map<String, String> headers,
    ) {
      if (uri.toString() == ipv4Endpoint) {
        return _jsonIp('203.0.113.10');
      }
      return const _FakeHttpResponse(statusCode: HttpStatus.serviceUnavailable);
    });

    expect(result.ipv4Address, '203.0.113.10');
    expect(result.ipv4Failed, isFalse);
    expect(result.ipv6Address, isNull);
    expect(result.ipv6Failed, isTrue);
  });

  test('rejects an address from the wrong family', () async {
    final ExternalIpLookupResult result = await _lookupWith((
      Uri uri,
      Map<String, String> headers,
    ) {
      if (uri.toString() == ipv4Endpoint) {
        return _jsonIp('2001:db8::10');
      }
      return _jsonIp('not-an-ip-address');
    });

    expect(result.ipv4Address, isNull);
    expect(result.ipv4Failed, isTrue);
    expect(result.ipv6Address, isNull);
    expect(result.ipv6Failed, isTrue);
  });

  test(
    'treats invalid JSON, JSON lists, and missing ip fields as failures',
    () async {
      final List<String> bodies = <String>[
        '{not json',
        '["203.0.113.10"]',
        '{"address":"203.0.113.10"}',
        '{"ip":542}',
      ];
      for (final String body in bodies) {
        final ExternalIpLookupResult result = await _lookupWith((
          Uri uri,
          Map<String, String> headers,
        ) {
          return _FakeHttpResponse(body: body);
        });

        expect(result.ipv4Address, isNull, reason: body);
        expect(result.ipv4Failed, isTrue, reason: body);
        expect(result.ipv6Address, isNull, reason: body);
        expect(result.ipv6Failed, isTrue, reason: body);
      }
    },
  );

  test('converts thrown network errors to failed family results', () async {
    final ExternalIpLookupResult result = await _lookupWith((
      Uri uri,
      Map<String, String> headers,
    ) {
      if (uri.toString() == ipv4Endpoint) {
        return _jsonIp('203.0.113.10');
      }
      return const _FakeHttpResponse(
        error: SocketException('IPv6 unreachable'),
      );
    });

    expect(result.ipv4Address, '203.0.113.10');
    expect(result.ipv4Failed, isFalse);
    expect(result.ipv6Address, isNull);
    expect(result.ipv6Failed, isTrue);
  });
}
