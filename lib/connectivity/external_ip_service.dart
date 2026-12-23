import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// Result of one opt-in external IP check.
///
/// IPv4 and IPv6 are fetched independently. An address is `null` when that
/// family failed, and the matching `*Failed` flag is true so the UI can explain
/// which family had no response.
class ExternalIpLookupResult {
  const ExternalIpLookupResult({
    required this.ipv4Address,
    required this.ipv6Address,
    required this.ipv4Failed,
    required this.ipv6Failed,
  });

  final String? ipv4Address;
  final String? ipv6Address;
  final bool ipv4Failed;
  final bool ipv6Failed;
}

/// Opt-in public IP lookup using the fixed ipify.org HTTPS endpoints.
///
/// Nothing in this class runs automatically. `ConnectivityDashboardPage` calls
/// [lookup] only after the user presses the external IP button. Keeping the
/// endpoints hard-coded prevents the app from being pointed at another server.
/// Each family uses its own endpoint, so an IPv4-only connection can still
/// return IPv4 while reporting IPv6 as unavailable.
class ExternalIpService {
  const ExternalIpService();

  static const String _ipv4Endpoint = 'https://api.ipify.org?format=json';
  static const String _ipv6Endpoint = 'https://api6.ipify.org?format=json';
  static const Duration _connectionTimeout = Duration(seconds: 8);
  static const Duration _requestTimeout = Duration(seconds: 10);

  /// Requests IPv4 and IPv6 in parallel and returns both outcomes.
  ///
  /// This method does not throw for network or parsing failures; those become
  /// failed family results. Only an unexpected platform error while setting up
  /// the futures could reject, and the dashboard also catches that case.
  Future<ExternalIpLookupResult> lookup() async {
    final List<_ExternalIpFamilyResult> results = await Future.wait(
      <Future<_ExternalIpFamilyResult>>[
        _lookupAddress(_ipv4Endpoint, InternetAddressType.IPv4),
        _lookupAddress(_ipv6Endpoint, InternetAddressType.IPv6),
      ],
    );
    return ExternalIpLookupResult(
      ipv4Address: results[0].address,
      ipv6Address: results[1].address,
      ipv4Failed: results[0].failed,
      ipv6Failed: results[1].failed,
    );
  }

  /// Fetches one endpoint and validates that it returned the expected family.
  ///
  /// Dependencies such as `HttpClient` are not exposed as configuration here;
  /// tests replace the Dart runtime's HTTP client with `HttpOverrides`.
  Future<_ExternalIpFamilyResult> _lookupAddress(
    String endpoint,
    InternetAddressType expectedAddressType,
  ) async {
    final HttpClient client = HttpClient()
      ..connectionTimeout = _connectionTimeout;
    try {
      final HttpClientRequest request = await client
          .getUrl(Uri.parse(endpoint))
          .timeout(_requestTimeout);
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      final HttpClientResponse response = await request.close().timeout(
        _requestTimeout,
      );
      if (response.statusCode != HttpStatus.ok) {
        await response.drain<void>();
        return const _ExternalIpFamilyResult.failed();
      }
      final String responseBody = await response
          .transform(utf8.decoder)
          .join()
          .timeout(_requestTimeout);
      final Object? decodedBody = jsonDecode(responseBody);
      if (decodedBody is! Map) {
        return const _ExternalIpFamilyResult.failed();
      }
      final Object? addressValue = decodedBody['ip'];
      if (addressValue is! String) {
        return const _ExternalIpFamilyResult.failed();
      }
      final InternetAddress? address = InternetAddress.tryParse(addressValue);
      if (address == null || address.type != expectedAddressType) {
        return const _ExternalIpFamilyResult.failed();
      }
      return _ExternalIpFamilyResult(address: address.address, failed: false);
    } catch (exception) {
      return const _ExternalIpFamilyResult.failed();
    } finally {
      client.close(force: true);
    }
  }
}

class _ExternalIpFamilyResult {
  const _ExternalIpFamilyResult({required this.address, required this.failed});

  const _ExternalIpFamilyResult.failed() : address = null, failed = true;

  final String? address;
  final bool failed;
}
