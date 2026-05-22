import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SafetyBanner extends StatelessWidget {
  const SafetyBanner({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = isDark ? Colors.white : AppTheme.textPrimary;
    final trailing = isDark ? Colors.white70 : AppTheme.textSecondary;

    return Material(
      color: AppTheme.safe.withValues(alpha: isDark ? 0.18 : 0.08),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              const Icon(Icons.shield_rounded, color: AppTheme.safe, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Public places only · No private homes · Report anything unsafe',
                  style: TextStyle(fontSize: 12, color: foreground),
                ),
              ),
              if (onTap != null)
                Icon(Icons.chevron_right, size: 20, color: trailing),
            ],
          ),
        ),
      ),
    );
  }
}
