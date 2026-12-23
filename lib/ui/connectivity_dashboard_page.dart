import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../connectivity/connectivity_models.dart';
import '../connectivity/connectivity_service.dart';
import '../connectivity/external_ip_service.dart';
import '../l10n/generated/app_localizations.dart';
import 'sections/addresses_section.dart';
import 'sections/bluetooth_section.dart';
import 'sections/cellular_section.dart';
import 'sections/external_ip_section.dart';
import 'sections/location_section.dart';
import 'sections/overview_section.dart';
import 'sections/wifi_section.dart';
import 'value_formatting.dart';

/// Main scrollable dashboard that coordinates data loading and user actions.
///
/// This widget is the only stateful screen. It:
/// - loads a snapshot on startup, on pull-to-refresh, after permission requests,
///   and after returning from the background;
/// - collapses concurrent/late responses using a request generation counter;
/// - shows Android permission notices and reloads after a permission prompt;
/// - runs the external IP lookup only when its button is pressed.
class ConnectivityDashboardPage extends StatefulWidget {
  const ConnectivityDashboardPage({
    super.key,
    this.connectivityService = const ConnectivityService(),
    this.externalIpService = const ExternalIpService(),
  });

  final ConnectivityService connectivityService;
  final ExternalIpService externalIpService;

  @override
  State<ConnectivityDashboardPage> createState() =>
      _ConnectivityDashboardPageState();
}

class _ConnectivityDashboardPageState extends State<ConnectivityDashboardPage>
    with WidgetsBindingObserver {
  static const String _locationPermissionGroup = 'location';
  static const String _phoneStatePermissionGroup = 'phoneState';
  static const String _bluetoothPermissionGroup = 'bluetoothConnect';

  ConnectivitySnapshot? _snapshot;
  Object? _loadError;
  DateTime? _lastRefreshed;
  bool _isLoading = true;
  bool _permissionRequestInProgress = false;
  int _loadRequestGeneration = 0;
  bool _wasPaused = false;
  bool _isCheckingExternalIp = false;
  ExternalIpLookupResult? _externalIpResult;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_loadSnapshot(showSpinner: true));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Tracks pause/resume so returning from Android settings refreshes data.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _wasPaused = true;
    } else if (state == AppLifecycleState.resumed && _wasPaused) {
      _wasPaused = false;
      unawaited(_loadSnapshot(showSpinner: false));
    }
  }

  /// Loads one snapshot from Android.
  ///
  /// Only the newest request may update state, so a slow earlier refresh cannot
  /// overwrite a newer permission or lifecycle refresh.
  Future<void> _loadSnapshot({required bool showSpinner}) async {
    final int requestGeneration = ++_loadRequestGeneration;
    if (showSpinner && mounted) {
      setState(() {
        _isLoading = true;
        _loadError = null;
      });
    }

    try {
      final ConnectivitySnapshot snapshot = await widget.connectivityService
          .loadSnapshot();
      if (!mounted || requestGeneration != _loadRequestGeneration) {
        return;
      }
      setState(() {
        _snapshot = snapshot;
        _loadError = null;
        _lastRefreshed = DateTime.now();
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted || requestGeneration != _loadRequestGeneration) {
        return;
      }
      setState(() {
        _loadError = error;
        _isLoading = false;
      });
    }
  }

  /// Pull-to-refresh reloads connectivity data, never the external IP.
  Future<void> _refresh() async {
    await _loadSnapshot(showSpinner: false);
  }

  /// Shows Android's permission prompt, then reloads the snapshot.
  ///
  /// The request is ignored while another prompt is already open. Permission
  /// denial is not fatal; sections simply keep showing their notices and
  /// available fields.
  Future<void> _requestPermission(String permissionGroup) async {
    if (_permissionRequestInProgress) {
      return;
    }
    setState(() {
      _permissionRequestInProgress = true;
    });
    try {
      await widget.connectivityService.requestPermission(permissionGroup);
    } catch (error) {
      debugPrint('Permission request failed: $error');
    } finally {
      if (mounted) {
        setState(() {
          _permissionRequestInProgress = false;
        });
      }
    }
    if (mounted) {
      await _loadSnapshot(showSpinner: false);
    }
  }

  /// Opens Android's app details page, usually to grant permissions manually.
  Future<void> _openAppSettings() async {
    try {
      await widget.connectivityService.openAppSettings();
    } catch (error) {
      debugPrint('Could not open app settings: $error');
    }
  }

  /// Runs the opt-in external IP lookup and stores the result for its section.
  ///
  /// Only the explicit button press reaches this method. A thrown exception is
  /// converted into a failed result for both address families.
  Future<void> _checkExternalIp() async {
    if (_isCheckingExternalIp) {
      return;
    }
    setState(() {
      _isCheckingExternalIp = true;
    });
    ExternalIpLookupResult result;
    try {
      result = await widget.externalIpService.lookup();
    } catch (error) {
      debugPrint('External IP lookup failed: $error');
      result = const ExternalIpLookupResult(
        ipv4Address: null,
        ipv6Address: null,
        ipv4Failed: true,
        ipv6Failed: true,
      );
    }
    if (!mounted) {
      return;
    }
    setState(() {
      _externalIpResult = result;
      _isCheckingExternalIp = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(localizations.appTitle)),
      body: _buildBody(context),
    );
  }

  /// Builds either the initial loading spinner, the load-error state, or the
  /// grouped section list with pull-to-refresh.
  Widget _buildBody(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    if (_isLoading && _snapshot == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final ConnectivitySnapshot? snapshot = _snapshot;
    if (snapshot == null) {
      return RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: <Widget>[
            SizedBox(height: MediaQuery.sizeOf(context).height * 0.25),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Text(
                  localizations.loadFailed,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final DateTime? lastRefreshed = _lastRefreshed;
    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(top: 8, bottom: 24),
        children: <Widget>[
          if (_loadError != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Text(
                localizations.loadFailed,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ),
          if (lastRefreshed != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Text(
                localizations.lastRefreshed(
                  formatLocalizedTime(context, lastRefreshed),
                ),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          OverviewSection(snapshot: snapshot),
          AddressesSection(snapshot: snapshot),
          WifiSection(
            snapshot: snapshot,
            onRequestLocationPermission: () =>
                unawaited(_requestPermission(_locationPermissionGroup)),
            onOpenSettings: () => unawaited(_openAppSettings()),
          ),
          CellularSection(
            snapshot: snapshot,
            onRequestPhonePermission: () =>
                unawaited(_requestPermission(_phoneStatePermissionGroup)),
            onOpenSettings: () => unawaited(_openAppSettings()),
          ),
          BluetoothSection(
            snapshot: snapshot,
            onRequestBluetoothPermission: () =>
                unawaited(_requestPermission(_bluetoothPermissionGroup)),
            onOpenSettings: () => unawaited(_openAppSettings()),
          ),
          LocationSection(
            snapshot: snapshot,
            onRequestLocationPermission: () =>
                unawaited(_requestPermission(_locationPermissionGroup)),
            onOpenSettings: () => unawaited(_openAppSettings()),
          ),
          ExternalIpSection(
            isChecking: _isCheckingExternalIp,
            result: _externalIpResult,
            onCheckExternalIp: () => unawaited(_checkExternalIp()),
          ),
        ],
      ),
    );
  }
}
