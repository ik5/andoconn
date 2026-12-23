import 'package:material_ui/material_ui.dart';

import '../../connectivity/connectivity_models.dart';
import '../../l10n/generated/app_localizations.dart';
import '../localized_values.dart';
import '../widgets/detail_widgets.dart';

/// Card for cellular data state, SIM details, and the phone-state notice.
class CellularSection extends StatelessWidget {
  const CellularSection({
    super.key,
    required this.snapshot,
    required this.onRequestPhonePermission,
    required this.onOpenSettings,
  });

  final ConnectivitySnapshot snapshot;
  final VoidCallback onRequestPhonePermission;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    final PermissionSnapshot permissions = snapshot.permissions;
    final CellularSnapshot cellular = snapshot.cellular;

    return SectionCard(
      title: localizations.cellularTitle,
      icon: Icons.cell_tower_outlined,
      children: <Widget>[
        if (!permissions.phoneStateGranted)
          PermissionNotice(
            message: localizations.phonePermissionRationale,
            onGrant: onRequestPhonePermission,
            onOpenSettings: onOpenSettings,
          ),
        DetailRow(
          label: localizations.cellularDataEnabledLabel,
          value: localizeBoolean(localizations, cellular.dataEnabled),
        ),
        DetailRow(
          label: localizations.defaultDataSubscriptionLabel,
          value: cellular.defaultDataSubscriptionId == null
              ? null
              : localizations.subscriptionIdValue(
                  cellular.defaultDataSubscriptionId!,
                ),
        ),
        if (cellular.sims.isEmpty)
          MutedText(localizations.noSims)
        else
          for (int index = 0; index < cellular.sims.length; index++)
            _SimDetails(
              title: localizations.simSlotTitle(index + 1),
              sim: cellular.sims[index],
            ),
      ],
    );
  }
}

class _SimDetails extends StatelessWidget {
  const _SimDetails({required this.title, required this.sim});

  final String title;
  final SimSnapshot sim;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    final int? displayedSlotNumber = sim.slotIndex == null
        ? null
        : sim.slotIndex! + 1;
    return DetailGroup(
      title: title,
      children: <Widget>[
        DetailRow(
          label: localizations.carrierNameLabel,
          value: sim.carrierName,
        ),
        DetailRow(
          label: localizations.displayNameLabel,
          value: sim.displayName,
        ),
        DetailRow(
          label: localizations.subscriptionIdLabel,
          value: sim.subscriptionId?.toString(),
        ),
        DetailRow(
          label: localizations.simSlotLabel,
          value: displayedSlotNumber?.toString(),
        ),
        DetailRow(
          label: localizations.simTypeLabel,
          value: localizeSimType(localizations, sim.isEmbedded),
        ),
        DetailRow(
          label: localizations.mobileCountryCodeLabel,
          value: sim.mobileCountryCode,
        ),
        DetailRow(
          label: localizations.mobileNetworkCodeLabel,
          value: sim.mobileNetworkCode,
        ),
        DetailRow(label: localizations.countryIsoLabel, value: sim.countryIso),
        DetailRow(
          label: localizations.roamingLabel,
          value: localizeBoolean(localizations, sim.roaming),
        ),
        DetailRow(
          label: localizations.defaultDataSimLabel,
          value: localizeBoolean(localizations, sim.isDefaultDataSubscription),
        ),
        DetailRow(
          label: localizations.simStateLabel,
          value: localizeSimState(localizations, sim.simState),
        ),
        DetailRow(
          label: localizations.dataNetworkTypeLabel,
          value: sim.dataNetworkType,
        ),
        DetailRow(
          label: localizations.voiceNetworkTypeLabel,
          value: sim.voiceNetworkType,
        ),
        DetailRow(
          label: localizations.dataStateLabel,
          value: localizeDataState(localizations, sim.dataState),
        ),
        DetailRow(
          label: localizations.signalLevelLabel,
          value: sim.signalStrengthLevel?.toString(),
        ),
        DetailRow(
          label: localizations.signalDbmLabel,
          value: sim.signalStrengthDbm?.toString(),
        ),
        if (sim.signalStrengths.isNotEmpty)
          DetailGroup(
            title: localizations.signalStrengthsGroupTitle,
            children: <Widget>[
              for (final CellSignalSnapshot signal in sim.signalStrengths)
                DetailRow(
                  label: signal.networkType ?? localizations.notAvailable,
                  value: signal.dbm == null ? null : '${signal.dbm} dBm',
                ),
            ],
          ),
      ],
    );
  }
}
