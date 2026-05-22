import 'dart:convert';

import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar(
      {super.key,
      required this.url,
      this.radius = 24,
      this.showBorder = false});

  final String url;
  final double radius;
  final bool showBorder;

  static bool isLocalPreset(String value) => value.startsWith('avatar:');

  static Color presetColor(String value) {
    const colors = [
      Color(0xFF5B4AE8),
      Color(0xFF00A6A6),
      Color(0xFFFF6B6B),
      Color(0xFFFFB703),
      Color(0xFF2D6A4F),
      Color(0xFF8E44AD),
    ];
    final index =
        value.codeUnits.fold<int>(0, (sum, code) => sum + code) % colors.length;
    return colors[index];
  }

  @override
  Widget build(BuildContext context) {
    final hasNetworkImage =
        url.startsWith('http://') || url.startsWith('https://');
    final hasDataImage = url.startsWith('data:image/');
    ImageProvider? backgroundImage;
    if (hasNetworkImage) {
      backgroundImage = NetworkImage(url);
    } else if (hasDataImage) {
      backgroundImage = MemoryImage(base64Decode(url.split(',').last));
    }
    final backgroundColor = url.isEmpty
        ? Theme.of(context).colorScheme.surfaceContainerHighest
        : presetColor(url);

    return Container(
      padding: showBorder ? const EdgeInsets.all(2) : null,
      decoration: showBorder
          ? const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                  colors: [Color(0xFF5B4AE8), Color(0xFFFF6BCB)]))
          : null,
      child: CircleAvatar(
        radius: radius,
        backgroundColor: backgroundColor,
        backgroundImage: backgroundImage,
        onBackgroundImageError: backgroundImage == null ? null : (_, __) {},
        child: hasNetworkImage || hasDataImage
            ? null
            : Icon(Icons.person, size: radius, color: Colors.white),
      ),
    );
  }
}
