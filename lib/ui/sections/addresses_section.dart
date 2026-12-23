import 'package:material_ui/material_ui.dart';

import '../../connectivity/connectivity_models.dart';
import '../../l10n/generated/app_localizations.dart';
import '../localized_values.dart';
import '../value_formatting.dart';
import '../widgets/detail_widgets.dart';

/// Card for active network capabilities, addresses, routes, DNS, and interfaces.
class AddressesSection extends StatelessWidget {
  const AddressesSection({super.key, required this.snapshot});

  final ConnectivitySnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    final OverviewSnapshot overview = snapshot.overview;
    final NetworkSnapshot? defaultNetwork = overview.defaultNetwork;
    final List<NetworkSnapshot> otherNetworks = overview.networks
        .where((network) => !network.isDefault)
        .toList(growable: false);
    final List<NetworkInterfaceSnapshot> upOrUnknownInterfaces = snapshot
        .networkInterfaces
        .where((networkInterface) => networkInterface.isUp != false)
        .toList(growable: false);
    final List<NetworkInterfaceSnapshot> downInterfaces = snapshot
        .networkInterfaces
        .where((networkInterface) => networkInterface.isUp == false)
        .toList(growable: false);

    return SectionCard(
      title: localizations.addressesTitle,
      icon: Icons.lan_outlined,
      children: <Widget>[
        if (defaultNetwork == null)
          MutedText(localizations.noActiveNetwork)
        else
          NetworkDetails(
            title: localizations.defaultNetworkGroupTitle,
            network: defaultNetwork,
          ),
        for (int index = 0; index < otherNetworks.length; index++)
          NetworkDetails(
            title: localizations.activeNetworkTitle(index + 1),
            network: otherNetworks[index],
          ),
        if (snapshot.networkInterfaces.isEmpty)
          DetailGroup(
            title: localizations.networkInterfacesGroupTitle,
            children: <Widget>[MutedText(localizations.noInterfaces)],
          )
        else ...<Widget>[
          if (upOrUnknownInterfaces.isNotEmpty)
            CollapsibleDetailGroup(
              title: localizations.networkInterfacesGroupTitleCount(
                upOrUnknownInterfaces.length,
              ),
              children: <Widget>[
                for (final NetworkInterfaceSnapshot networkInterface
                    in upOrUnknownInterfaces)
                  _NetworkInterfaceDetails(networkInterface: networkInterface),
              ],
            ),
          if (downInterfaces.isNotEmpty)
            CollapsibleDetailGroup(
              title: localizations.downNetworkInterfacesGroupTitle(
                downInterfaces.length,
              ),
              children: <Widget>[
                for (final NetworkInterfaceSnapshot networkInterface
                    in downInterfaces)
                  _NetworkInterfaceDetails(networkInterface: networkInterface),
              ],
            ),
        ],
      ],
    );
  }
}

/// Capability/address/DNS rows for one [NetworkSnapshot].
///
/// Used both for the default network and for any additional active networks.
class NetworkDetails extends StatelessWidget {
  const NetworkDetails({super.key, required this.title, required this.network});

  final String title;
  final NetworkSnapshot network;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    return DetailGroup(
      title: title,
      children: <Widget>[
        DetailRow(
          label: localizations.transportsLabel,
          value: joinNonEmpty(
            network.transports.map(
              (transport) =>
                  localizeTransportName(localizations, transport) ?? transport,
            ),
            ', ',
          ),
        ),
        DetailRow(
          label: localizations.internetCapabilityLabel,
          value: localizeBoolean(localizations, network.internet),
        ),
        DetailRow(
          label: localizations.validatedCapabilityLabel,
          value: localizeBoolean(localizations, network.validated),
        ),
        DetailRow(
          label: localizations.captivePortalLabel,
          value: localizeBoolean(localizations, network.captivePortal),
        ),
        DetailRow(
          label: localizations.meteredLabel,
          value: localizeBoolean(localizations, network.metered),
        ),
        DetailRow(
          label: localizations.interfaceNameLabel,
          value: network.interfaceName,
        ),
        DetailRow(
          label: localizations.linkAddressesLabel,
          value: joinNonEmpty(network.linkAddresses, '\n'),
        ),
        DetailRow(
          label: localizations.routesLabel,
          value: _formatRoutes(network.routes),
        ),
        DetailRow(
          label: localizations.dnsServersLabel,
          value: joinNonEmpty(network.dnsServers, '\n'),
        ),
        DetailRow(
          label: localizations.searchDomainsLabel,
          value: joinNonEmpty(network.searchDomains, '\n'),
        ),
        DetailRow(
          label: localizations.privateDnsLabel,
          value: localizeBoolean(localizations, network.privateDnsActive),
        ),
        DetailRow(
          label: localizations.privateDnsHostnameLabel,
          value: network.privateDnsHostname,
        ),
        DetailRow(
          label: localizations.httpProxyLabel,
          value: network.httpProxy,
        ),
        DetailRow(
          label: localizations.downstreamBandwidthLabel,
          value: network.downstreamBandwidthKbps?.toString(),
        ),
        DetailRow(
          label: localizations.upstreamBandwidthLabel,
          value: network.upstreamBandwidthKbps?.toString(),
        ),
      ],
    );
  }

  String? _formatRoutes(List<NetworkRouteSnapshot> routes) {
    final List<String> formattedRoutes = <String>[];
    for (final NetworkRouteSnapshot route in routes) {
      final List<String> parts = <String>[
        if (route.destination != null) route.destination!,
        if (route.gateway != null) '→ ${route.gateway}',
        if (route.interfaceName != null) '[${route.interfaceName}]',
      ];
      if (parts.isNotEmpty) {
        formattedRoutes.add(parts.join(' '));
      }
    }
    if (formattedRoutes.isEmpty) {
      return null;
    }
    return formattedRoutes.join('\n');
  }
}

class _NetworkInterfaceDetails extends StatelessWidget {
  const _NetworkInterfaceDetails({required this.networkInterface});

  final NetworkInterfaceSnapshot networkInterface;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    final String interfaceName = networkInterface.name.trim();
    return DetailGroup(
      title: interfaceName.isEmpty ? localizations.notAvailable : interfaceName,
      children: <Widget>[
        DetailRow(
          label: localizations.interfaceUpLabel,
          value: localizeBoolean(localizations, networkInterface.isUp),
        ),
        DetailRow(
          label: localizations.interfaceMtuLabel,
          value: networkInterface.maximumTransmissionUnit?.toString(),
        ),
        DetailRow(
          label: localizations.interfaceAddressesLabel,
          value: joinNonEmpty(networkInterface.addresses, '\n'),
        ),
      ],
    );
  }
}
