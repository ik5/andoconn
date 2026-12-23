import 'package:material_ui/material_ui.dart';

import '../../connectivity/connectivity_models.dart';
import '../../l10n/generated/app_localizations.dart';
import '../localized_values.dart';
import '../widgets/detail_widgets.dart';

/// Card for the current Wi-Fi connection and its permission notices.
class WifiSection extends StatelessWidget {
  const WifiSection({
    super.key,
    required this.snapshot,
    required this.onRequestLocationPermission,
    required this.onOpenSettings,
  });

  final ConnectivitySnapshot snapshot;
  final VoidCallback onRequestLocationPermission;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    final PermissionSnapshot permissions = snapshot.permissions;
    final WifiSnapshot wifi = snapshot.wifi;
    final bool locationServicesDisabled =
        snapshot.location.locationEnabled == false;

    final List<Widget> permissionNotices = <Widget>[
      if (!permissions.hasAnyLocationPermission)
        PermissionNotice(
          message: localizations.wifiPermissionRationale,
          onGrant: onRequestLocationPermission,
          onOpenSettings: onOpenSettings,
        )
      else if (!permissions.fineLocationGranted)
        PermissionNotice(
          message: localizations.wifiPreciseLocationMessage,
          onGrant: onRequestLocationPermission,
          onOpenSettings: onOpenSettings,
        )
      else if (locationServicesDisabled && wifi.enabled == true)
        PermissionNotice(message: localizations.wifiLocationServicesMessage),
    ];

    return SectionCard(
      title: localizations.wifiTitle,
      icon: Icons.wifi,
      children: <Widget>[
        ...permissionNotices,
        DetailRow(
          label: localizations.wifiEnabledLabel,
          value: localizeBoolean(localizations, wifi.enabled),
        ),
        DetailRow(label: localizations.ssidLabel, value: wifi.networkName),
        DetailRow(
          label: localizations.signalStrengthLabel,
          value: wifi.signalStrengthDbm?.toString(),
        ),
        DetailRow(
          label: localizations.linkSpeedLabel,
          value: wifi.linkSpeedMbps?.toString(),
        ),
        DetailRow(
          label: localizations.receiveLinkSpeedLabel,
          value: wifi.receiveLinkSpeedMbps?.toString(),
        ),
        DetailRow(
          label: localizations.transmitLinkSpeedLabel,
          value: wifi.transmitLinkSpeedMbps?.toString(),
        ),
        DetailRow(
          label: localizations.frequencyLabel,
          value: wifi.frequencyMhz?.toString(),
        ),
        DetailRow(
          label: localizations.channelLabel,
          value: wifi.channel?.toString(),
        ),
        DetailRow(
          label: localizations.bandLabel,
          value: localizeWifiBand(localizations, wifi.band),
        ),
        DetailRow(
          label: localizations.wifiStandardLabel,
          value: localizeWifiStandard(localizations, wifi.standard),
        ),
        DetailRow(
          label: localizations.securityTypeLabel,
          value: localizeWifiSecurityType(localizations, wifi.securityType),
        ),
      ],
    );
  }
}
