import 'package:material_ui/material_ui.dart';

import '../../connectivity/connectivity_models.dart';
import '../../l10n/generated/app_localizations.dart';
import '../localized_values.dart';
import '../value_formatting.dart';
import '../widgets/detail_widgets.dart';

/// Card for location providers, last known fixes, and GNSS satellite counts.
class LocationSection extends StatelessWidget {
  const LocationSection({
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
    final LocationSnapshot location = snapshot.location;

    final String? enabledProviders = joinNonEmpty(
      location.providers.map(
        (provider) => localizeProviderName(localizations, provider) ?? provider,
      ),
      ', ',
    );

    return SectionCard(
      title: localizations.locationTitle,
      icon: Icons.location_on_outlined,
      children: <Widget>[
        if (!permissions.hasAnyLocationPermission)
          PermissionNotice(
            message: localizations.locationPermissionRationale,
            onGrant: onRequestLocationPermission,
            onOpenSettings: onOpenSettings,
          )
        else if (!permissions.fineLocationGranted)
          PermissionNotice(
            message: localizations.preciseLocationRationale,
            onGrant: onRequestLocationPermission,
            onOpenSettings: onOpenSettings,
          ),
        DetailRow(
          label: localizations.locationServicesLabel,
          value: localizeBoolean(localizations, location.locationEnabled),
        ),
        DetailRow(
          label: localizations.gpsProviderLabel,
          value: localizeBoolean(localizations, location.gpsProviderEnabled),
        ),
        DetailRow(
          label: localizations.networkProviderLabel,
          value: localizeBoolean(
            localizations,
            location.networkProviderEnabled,
          ),
        ),
        DetailRow(
          label: localizations.passiveProviderLabel,
          value: localizeBoolean(
            localizations,
            location.passiveProviderEnabled,
          ),
        ),
        DetailRow(label: localizations.providersLabel, value: enabledProviders),
        if (permissions.hasAnyLocationPermission)
          CountedDetailGroup(
            title: localizations.locationFixGroupTitle,
            countedTitle: localizations.locationFixGroupTitleCount(
              location.locations.length,
            ),
            elementCount: location.locations.length,
            children: <Widget>[
              if (location.locations.isEmpty)
                MutedText(localizations.noLocationFixes)
              else
                for (final LocationFixSnapshot fix in location.locations)
                  _LocationFixDetails(fix: fix),
            ],
          ),
        DetailGroup(
          title: localizations.gnssGroupTitle,
          children: <Widget>[
            DetailRow(
              label: localizations.satellitesVisibleLabel,
              value: location.gnss?.satelliteCount?.toString(),
            ),
            DetailRow(
              label: localizations.satellitesUsedLabel,
              value: location.gnss?.usedInFixCount?.toString(),
            ),
            DetailRow(
              label: localizations.constellationsLabel,
              value: _formatConstellations(localizations, location.gnss),
            ),
            DetailRow(
              label: localizations.averageCn0Label,
              value: formatDecimal(
                location.gnss?.averageCn0DbHz,
                fractionDigits: 1,
              ),
            ),
            DetailRow(
              label: localizations.constellationAverageCn0Label,
              value: _formatConstellationAverageCn0(
                localizations,
                location.gnss,
              ),
            ),
          ],
        ),
      ],
    );
  }

  String? _formatConstellationAverageCn0(
    AppLocalizations localizations,
    GnssSnapshot? gnss,
  ) {
    if (gnss == null || gnss.constellationAverageCn0DbHz.isEmpty) {
      return null;
    }
    return gnss.constellationAverageCn0DbHz.entries
        .map(
          (entry) =>
              '${localizeConstellationName(localizations, entry.key) ?? entry.key}: '
              '${formatDecimal(entry.value, fractionDigits: 1)}',
        )
        .join('\n');
  }

  String? _formatConstellations(
    AppLocalizations localizations,
    GnssSnapshot? gnss,
  ) {
    if (gnss == null || gnss.constellationCounts.isEmpty) {
      return null;
    }
    return gnss.constellationCounts.entries
        .map(
          (entry) =>
              '${localizeConstellationName(localizations, entry.key) ?? entry.key}: ${entry.value}',
        )
        .join('\n');
  }
}

class _LocationFixDetails extends StatelessWidget {
  const _LocationFixDetails({required this.fix});

  final LocationFixSnapshot fix;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    final String? providerName = localizeProviderName(
      localizations,
      fix.provider,
    );
    return DetailGroup(
      title: providerName ?? localizations.notAvailable,
      children: <Widget>[
        DetailRow(label: localizations.providerLabel, value: providerName),
        DetailRow(
          label: localizations.latitudeLabel,
          value: formatDecimal(fix.latitude, fractionDigits: 6),
        ),
        DetailRow(
          label: localizations.longitudeLabel,
          value: formatDecimal(fix.longitude, fractionDigits: 6),
        ),
        DetailRow(
          label: localizations.accuracyLabel,
          value: formatDecimal(fix.accuracyMeters, fractionDigits: 1),
        ),
        DetailRow(
          label: localizations.altitudeLabel,
          value: formatDecimal(fix.altitudeMeters, fractionDigits: 1),
        ),
        DetailRow(
          label: localizations.speedLabel,
          value: formatDecimal(fix.speedMetersPerSecond, fractionDigits: 2),
        ),
        DetailRow(
          label: localizations.bearingLabel,
          value: formatDecimal(fix.bearingDegrees, fractionDigits: 1),
        ),
        DetailRow(
          label: localizations.fixTimeLabel,
          value: formatTimestamp(context, fix.timestampMillis),
        ),
        DetailRow(
          label: localizations.mockLocationLabel,
          value: localizeBoolean(localizations, fix.mocked),
        ),
      ],
    );
  }
}
