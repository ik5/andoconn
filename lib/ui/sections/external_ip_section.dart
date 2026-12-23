import 'package:material_ui/material_ui.dart';

import '../../connectivity/external_ip_service.dart';
import '../../l10n/generated/app_localizations.dart';
import '../widgets/detail_widgets.dart';

/// Card for the opt-in external IP lookup.
///
/// It never fetches on its own: the [FilledButton] calls [onCheckExternalIp]
/// only when the user taps it. Separate rows show IPv4 and IPv6 outcomes.
class ExternalIpSection extends StatelessWidget {
  const ExternalIpSection({
    super.key,
    required this.isChecking,
    required this.result,
    required this.onCheckExternalIp,
  });

  final bool isChecking;
  final ExternalIpLookupResult? result;
  final VoidCallback onCheckExternalIp;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context);
    final ExternalIpLookupResult? lookupResult = result;

    String? ipv4Value;
    String? ipv6Value;
    if (lookupResult != null) {
      ipv4Value =
          lookupResult.ipv4Address ??
          (lookupResult.ipv4Failed
              ? localizations.externalIpLookupFailed
              : null);
      ipv6Value =
          lookupResult.ipv6Address ??
          (lookupResult.ipv6Failed ? localizations.externalIpNoIpv6 : null);
    }

    return SectionCard(
      title: localizations.externalIpTitle,
      icon: Icons.public,
      children: <Widget>[
        MutedText(localizations.externalIpDescription),
        MutedText(localizations.externalIpProviderNote),
        const SizedBox(height: 8),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: FilledButton.icon(
            onPressed: isChecking ? null : onCheckExternalIp,
            icon: isChecking
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.public),
            label: Text(
              isChecking
                  ? localizations.checkingExternalIp
                  : localizations.checkExternalIpButton,
            ),
          ),
        ),
        const SizedBox(height: 10),
        if (lookupResult == null)
          MutedText(localizations.externalIpNotChecked)
        else ...<Widget>[
          DetailRow(label: localizations.ipv4AddressLabel, value: ipv4Value),
          DetailRow(label: localizations.ipv6AddressLabel, value: ipv6Value),
        ],
      ],
    );
  }
}
