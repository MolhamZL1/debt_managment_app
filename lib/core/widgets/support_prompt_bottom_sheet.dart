import 'package:flutter/material.dart';

import '../../features/support/presentation/views/support_view.dart';
import '../../generated/l10n.dart';

/// Opens the soft developer-support prompt sheet after positive milestones.
Future<void> showSupportPromptBottomSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => SupportPromptBottomSheet(parentContext: context),
  );
}

/// Sleek, dismissible bottom sheet inviting happy users to support Sajilha.
class SupportPromptBottomSheet extends StatelessWidget {
  const SupportPromptBottomSheet({super.key, required this.parentContext});

  final BuildContext parentContext;

  static const Color _emeraldDark = Color(0xFF0B5D47);
  static const Color _mintAccent = Color(0xFF149C77);
  static const Color _royalGold = Color(0xFFD4AF37);

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [_emeraldDark, _mintAccent], begin: Alignment.topRight, end: Alignment.bottomLeft),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: _royalGold.withOpacity(0.55), width: 1.4),
                ),
                child: const Icon(Icons.coffee_rounded, color: _royalGold, size: 30),
              ),
            ),
            const SizedBox(height: 16),
            Text(l10n.supportPromptTitle, textAlign: TextAlign.center, style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 8),
            Text(
              l10n.supportPromptBody,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(color: isDark ? Colors.white70 : Colors.black54, height: 1.5),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () {
                Navigator.pop(context);
                if (parentContext.mounted) showSupportBottomSheet(parentContext);
              },
              style: FilledButton.styleFrom(
                backgroundColor: _emeraldDark,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: const Icon(Icons.favorite_rounded, color: _royalGold),
              label: Text(l10n.supportPromptAction),
            ),
            const SizedBox(height: 8),
            TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.maybeLater)),
          ],
        ),
      ),
    );
  }
}
