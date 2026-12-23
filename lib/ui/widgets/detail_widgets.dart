import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';

/// Shared building blocks for the grouped dashboard.
///
/// - [SectionCard] is one top-level collapsible card (an `ExpansionTile`).
/// - [DetailGroup] groups related rows inside a card (for example one SIM).
/// - [DetailRow] shows a label on the start side and a value on the end side.
/// - [MutedText] shows explanatory or empty-state text.
/// - [PermissionNotice] explains a missing permission and offers actions.
///
/// Layout uses start/end concepts instead of fixed left/right where possible so
/// future right-to-left translations can mirror the dashboard.

/// Top-level collapsible dashboard section. Expanded by default.
class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        initiallyExpanded: true,
        maintainState: true,
        shape: const Border(),
        collapsedShape: const Border(),
        leading: Icon(icon, color: theme.colorScheme.primary),
        iconColor: theme.colorScheme.primary,
        collapsedIconColor: theme.colorScheme.onSurfaceVariant,
        title: Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: children,
      ),
    );
  }
}

/// Heading and container for a related set of [DetailRow] widgets.
class DetailGroup extends StatelessWidget {
  const DetailGroup({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.secondary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          ...children,
        ],
      ),
    );
  }
}

/// One label/value pair. A `null` value shows the localized "Not available".
class DetailRow extends StatelessWidget {
  const DetailRow({super.key, required this.label, required this.value});

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppLocalizations localizations = AppLocalizations.of(context);
    final String? displayedValue = value;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            flex: 5,
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 6,
            child: Text(
              displayedValue ?? localizations.notAvailable,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: displayedValue == null
                    ? theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.7)
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Small secondary text used for descriptions and empty states.
class MutedText extends StatelessWidget {
  const MutedText(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(
        text,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// Explanation shown when Android requires a runtime permission for a section.
///
/// [onGrant] triggers the system permission dialog. [onOpenSettings] opens the
/// app's system settings page, which helps when Android will no longer show the
/// dialog. Either callback can be omitted for a notice without buttons.
class PermissionNotice extends StatelessWidget {
  const PermissionNotice({
    super.key,
    required this.message,
    this.onGrant,
    this.onOpenSettings,
  });

  final String message;
  final VoidCallback? onGrant;
  final VoidCallback? onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppLocalizations localizations = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            message,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSecondaryContainer,
            ),
          ),
          if (onGrant != null || onOpenSettings != null) ...<Widget>[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: <Widget>[
                if (onGrant != null)
                  FilledButton.tonal(
                    onPressed: onGrant,
                    child: Text(localizations.grantPermission),
                  ),
                if (onOpenSettings != null)
                  TextButton(
                    onPressed: onOpenSettings,
                    child: Text(localizations.openAppSettings),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
