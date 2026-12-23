import 'package:material_ui/material_ui.dart';

import '../../l10n/generated/app_localizations.dart';
import '../glossary.dart';

/// Shares the even/odd zebra parity with nested rows and groups.
class ZebraScope extends InheritedWidget {
  const ZebraScope({super.key, required this.isOdd, required super.child});

  final bool isOdd;

  static bool? maybeIsOdd(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ZebraScope>()?.isOdd;
  }

  @override
  bool updateShouldNotify(ZebraScope oldWidget) => oldWidget.isOdd != isOdd;
}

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

/// Wraps row-like children with alternating [ZebraScope] parity.
///
/// Permission notices, muted text, spacers, and aligned buttons do not consume
/// a stripe, so the alternation follows the actual detail rows.
List<Widget> applyZebraStriping(List<Widget> children) {
  final List<Widget> stripedChildren = <Widget>[];
  int stripeIndex = 0;
  for (final Widget child in children) {
    final bool consumesStripe =
        child is! PermissionNotice &&
        child is! MutedText &&
        child is! SizedBox &&
        child is! Align;
    stripedChildren.add(
      ZebraScope(isOdd: consumesStripe && stripeIndex.isOdd, child: child),
    );
    if (consumesStripe) {
      stripeIndex += 1;
    }
  }
  return stripedChildren;
}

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
        children: applyZebraStriping(children),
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
    final bool isOddGroup = ZebraScope.maybeIsOdd(context) ?? false;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 10),
      decoration: BoxDecoration(
        color: detailGroupBackgroundColor(theme, isOddGroup),
        borderRadius: BorderRadius.circular(10),
      ),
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
          ...applyZebraStriping(children),
        ],
      ),
    );
  }
}

/// The alternating background shared by groups at every nesting level.
Color detailGroupBackgroundColor(ThemeData theme, bool isOddGroup) {
  return isOddGroup
      ? theme.colorScheme.primaryContainer.withValues(alpha: 0.28)
      : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.34);
}

/// A [DetailGroup] whose rows stay hidden until the user expands it.
///
/// Used for long, low-interest lists such as down network interfaces so they
/// do not push the useful rows off screen.
class CollapsibleDetailGroup extends StatelessWidget {
  const CollapsibleDetailGroup({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isOddGroup = ZebraScope.maybeIsOdd(context) ?? false;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: detailGroupBackgroundColor(theme, isOddGroup),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ExpansionTile(
        initiallyExpanded: false,
        shape: const Border(),
        collapsedShape: const Border(),
        tilePadding: const EdgeInsets.symmetric(horizontal: 8),
        childrenPadding: const EdgeInsets.fromLTRB(8, 0, 8, 10),
        iconColor: theme.colorScheme.secondary,
        collapsedIconColor: theme.colorScheme.onSurfaceVariant,
        title: Text(
          title,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.secondary,
            fontWeight: FontWeight.w700,
          ),
        ),
        children: applyZebraStriping(children),
      ),
    );
  }
}

/// A detail group for a list of elements.
///
/// With zero or one element the group stays expanded and keeps [title]. With
/// more than one element it shows [countedTitle] and starts collapsed, so long
/// lists do not push other rows off screen.
class CountedDetailGroup extends StatelessWidget {
  const CountedDetailGroup({
    super.key,
    required this.title,
    required this.countedTitle,
    required this.elementCount,
    required this.children,
  });

  final String title;
  final String countedTitle;
  final int elementCount;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    if (elementCount <= 1) {
      return DetailGroup(title: title, children: children);
    }
    return CollapsibleDetailGroup(title: countedTitle, children: children);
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
    final bool isOddRow = ZebraScope.maybeIsOdd(context) ?? false;

    final TextStyle? labelStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final String? labelDescription =
        glossaryDescriptionForLabel(localizations, label) ??
        glossaryDescriptionForValue(localizations, label);
    final Widget labelText = labelDescription == null
        ? Text(label, style: labelStyle)
        : InkWell(
            onTap: () => showGlossaryDialog(
              context,
              title: label,
              description: labelDescription,
            ),
            borderRadius: BorderRadius.circular(4),
            child: Text(
              label,
              style: labelStyle?.copyWith(
                decoration: TextDecoration.underline,
                decorationStyle: TextDecorationStyle.dotted,
              ),
            ),
          );

    final TextStyle? valueStyle = theme.textTheme.bodyMedium?.copyWith(
      color: displayedValue == null
          ? theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.7)
          : null,
    );
    final String? valueDescription = displayedValue == null
        ? null
        : glossaryDescriptionForValue(localizations, displayedValue);
    final String displayedText = displayedValue ?? localizations.notAvailable;
    final Widget valueText = valueDescription == null
        ? Text(displayedText, style: valueStyle)
        : InkWell(
            onTap: () => showGlossaryDialog(
              context,
              title: displayedValue!,
              description: valueDescription,
            ),
            borderRadius: BorderRadius.circular(4),
            child: Text(
              displayedText,
              style: valueStyle?.copyWith(
                decoration: TextDecoration.underline,
                decorationStyle: TextDecorationStyle.dotted,
              ),
            ),
          );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isOddRow
            ? theme.colorScheme.secondaryContainer.withValues(alpha: 0.42)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(flex: 5, child: labelText),
          const SizedBox(width: 12),
          Expanded(flex: 6, child: valueText),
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
