import 'package:material_ui/material_ui.dart';

import '../../connectivity/connectivity_models.dart';
import '../../l10n/generated/app_localizations.dart';
import '../localized_values.dart';
import '../widgets/detail_widgets.dart';

/// Card for Bluetooth adapter state, paired devices, and connected devices.
class BluetoothSection extends StatelessWidget {
  const BluetoothSection({
    super.key,
    required this.snapshot,
    required this.onRequestBluetoothPermission,
    required this.onOpenSettings,
  });

  final ConnectivitySnapshot snapshot;
  final VoidCallback onRequestBluetoothPermission;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    final PermissionSnapshot permissions = snapshot.permissions;
    final BluetoothSnapshot bluetooth = snapshot.bluetooth;
    final bool displayDeviceLists =
        bluetooth.supported &&
        permissions.hasBluetoothPermission &&
        bluetooth.enabled == true;

    return SectionCard(
      title: localizations.bluetoothTitle,
      icon: Icons.bluetooth,
      children: <Widget>[
        DetailRow(
          label: localizations.bluetoothSupportedLabel,
          value: localizeBoolean(localizations, bluetooth.supported),
        ),
        if (bluetooth.supported && !permissions.hasBluetoothPermission)
          PermissionNotice(
            message: localizations.bluetoothPermissionRationale,
            onGrant: onRequestBluetoothPermission,
            onOpenSettings: onOpenSettings,
          ),
        DetailRow(
          label: localizations.bluetoothEnabledLabel,
          value: localizeBoolean(localizations, bluetooth.enabled),
        ),
        if (displayDeviceLists) ...<Widget>[
          CountedDetailGroup(
            title: localizations.bondedDevicesGroupTitle,
            countedTitle: localizations.bondedDevicesGroupTitleCount(
              bluetooth.bondedDevices.length,
            ),
            elementCount: bluetooth.bondedDevices.length,
            children: <Widget>[
              if (bluetooth.bondedDevices.isEmpty)
                MutedText(localizations.noBondedDevices)
              else
                for (
                  int index = 0;
                  index < bluetooth.bondedDevices.length;
                  index++
                )
                  _BondedDeviceDetails(
                    title: localizations.deviceNumberTitle(index + 1),
                    device: bluetooth.bondedDevices[index],
                  ),
            ],
          ),
          CountedDetailGroup(
            title: localizations.connectedDevicesGroupTitle,
            countedTitle: localizations.connectedDevicesGroupTitleCount(
              bluetooth.connectedDevices.length,
            ),
            elementCount: bluetooth.connectedDevices.length,
            children: <Widget>[
              if (bluetooth.connectedDevices.isEmpty)
                MutedText(localizations.noConnectedDevices)
              else
                for (
                  int index = 0;
                  index < bluetooth.connectedDevices.length;
                  index++
                )
                  _ConnectedDeviceDetails(
                    title: localizations.deviceNumberTitle(index + 1),
                    device: bluetooth.connectedDevices[index],
                  ),
            ],
          ),
        ],
      ],
    );
  }
}

class _BondedDeviceDetails extends StatelessWidget {
  const _BondedDeviceDetails({required this.title, required this.device});

  final String title;
  final BluetoothDeviceSnapshot device;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    return DetailGroup(
      title: title,
      children: <Widget>[
        DetailRow(label: localizations.deviceNameLabel, value: device.name),
        DetailRow(
          label: localizations.deviceTypeLabel,
          value: localizeBluetoothDeviceType(localizations, device.type),
        ),
      ],
    );
  }
}

class _ConnectedDeviceDetails extends StatelessWidget {
  const _ConnectedDeviceDetails({required this.title, required this.device});

  final String title;
  final ConnectedBluetoothDeviceSnapshot device;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    return DetailGroup(
      title: title,
      children: <Widget>[
        DetailRow(
          label: localizations.profileLabel,
          value: localizeBluetoothProfile(localizations, device.profile),
        ),
        DetailRow(label: localizations.deviceNameLabel, value: device.name),
      ],
    );
  }
}
