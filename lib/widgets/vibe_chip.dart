import 'package:flutter/material.dart';

import '../models/enums.dart';
import '../theme/app_theme.dart';

class VibeChip extends StatelessWidget {
  const VibeChip({
    super.key,
    required this.tag,
    this.selected = false,
    this.onTap,
  });

  final VibeTag tag;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor =
        isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB);

    return FilterChip(
      label: Text(tag.label, style: const TextStyle(fontSize: 12)),
      selected: selected,
      onSelected: onTap != null ? (_) => onTap!() : null,
      selectedColor: AppTheme.primary.withValues(alpha: 0.15),
      checkmarkColor: AppTheme.primary,
      side: BorderSide(color: selected ? AppTheme.primary : borderColor),
      padding: const EdgeInsets.symmetric(horizontal: 4),
    );
  }
}

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.category,
    this.selected = false,
    this.onTap,
  });

  final BubbleCategory category;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? Theme.of(context).cardColor : Colors.white;
    final borderColor =
        isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? category.color.withValues(alpha: 0.15) : bg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: selected ? category.color : borderColor,
                width: selected ? 2 : 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(category.icon, size: 18, color: category.color),
              const SizedBox(width: 6),
              Text(category.label,
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight:
                          selected ? FontWeight.w600 : FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }
}
