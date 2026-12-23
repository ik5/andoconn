import 'package:material_ui/material_ui.dart';

import '../../connectivity/connectivity_models.dart';
import '../../l10n/generated/app_localizations.dart';
import '../localized_values.dart';
import '../value_formatting.dart';
import '../widgets/detail_widgets.dart';

/// Overview card: airplane mode, data saver, active transports, and default SIM.
class OverviewSection extends StatelessWidget {
  const OverviewSection({super.key, required this.snapshot});

  final ConnectivitySnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    final OverviewSnapshot overview = snapshot.overview;
    final NetworkSnapshot? defaultNetwork = overview.defaultNetwork;
    final int? defaultDataSubscriptionId =
        overview.defaultDataSubscriptionId ??
        snapshot.cellular.defaultDataSubscriptionId;

    String? defaultNetworkValue;
    if (defaultNetwork == null) {
      defaultNetworkValue = localizations.noActiveNetwork;
    } else {
      defaultNetworkValue = joinNonEmpty(
        defaultNetwork.transports.map(
          (transport) =>
              localizeTransportName(localizations, transport) ?? transport,
        ),
        ', ',
      );
    }

    String? defaultSimName;
    if (defaultDataSubscriptionId != null) {
      for (final SimSnapshot sim in snapshot.cellular.sims) {
        if (sim.subscriptionId == defaultDataSubscriptionId) {
          defaultSimName = sim.carrierName ?? sim.displayName;
          break;
        }
      }
    }

    return SectionCard(
      title: localizations.overviewTitle,
      icon: Icons.dashboard_outlined,
      children: <Widget>[
        DetailRow(
          label: localizations.airplaneModeLabel,
          value: localizeBoolean(localizations, overview.airplaneMode),
        ),
        DetailRow(
          label: localizations.dataSaverLabel,
          value: localizeBoolean(localizations, overview.dataSaverEnabled),
        ),
        DetailRow(
          label: localizations.defaultNetworkLabel,
          value: defaultNetworkValue,
        ),
        DetailRow(
          label: localizations.defaultDataSubscriptionLabel,
          value: defaultDataSubscriptionId == null
              ? null
              : localizations.subscriptionIdValue(defaultDataSubscriptionId),
        ),
        DetailRow(
          label: localizations.defaultDataSimLabel,
          value: defaultSimName,
        ),
        DetailRow(
          label: localizations.androidVersionLabel,
          value: overview.androidVersion,
        ),
        DetailRow(
          label: localizations.apiLevelLabel,
          value: overview.apiLevel?.toString(),
        ),
        DetailRow(
          label: localizations.securityPatchLabel,
          value: overview.securityPatchLevel,
        ),
        DetailGroup(
          title: localizations.deviceFeaturesGroupTitle,
          children: <Widget>[
            DetailRow(
              label: localizations.wifiHardwareLabel,
              value: localizeBoolean(
                localizations,
                overview.deviceFeatures.wifi,
              ),
            ),
            DetailRow(
              label: localizations.telephonyHardwareLabel,
              value: localizeBoolean(
                localizations,
                overview.deviceFeatures.telephony,
              ),
            ),
            DetailRow(
              label: localizations.bluetoothHardwareLabel,
              value: localizeBoolean(
                localizations,
                overview.deviceFeatures.bluetooth,
              ),
            ),
            DetailRow(
              label: localizations.gpsHardwareLabel,
              value: localizeBoolean(
                localizations,
                overview.deviceFeatures.gps,
              ),
            ),
            DetailRow(
              label: localizations.esimCapableLabel,
              value: localizeBoolean(
                localizations,
                overview.deviceFeatures.esim,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
