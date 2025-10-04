import 'package:flutter/material.dart';

class SoundItem {
  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final Gradient? gradient;
  final String? assetPath;
  final String? url;

  SoundItem({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    this.gradient,
    this.assetPath,
    this.url,
  }) : assert(
          assetPath != null || url != null,
          'Either assetPath or url must be provided',
        );

  SoundItem copyWith({
    String? id,
    String? name,
    IconData? icon,
    Color? color,
    Gradient? gradient,
    String? assetPath,
    String? url,
  }) {
    return SoundItem(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      gradient: gradient ?? this.gradient,
      assetPath: assetPath ?? this.assetPath,
      url: url ?? this.url,
    );
  }

  @override
  String toString() {
    return 'SoundItem(id: $id, name: $name, assetPath: $assetPath, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SoundItem &&
        other.id == id &&
        other.name == name &&
        other.icon == icon &&
        other.color == color &&
        other.gradient == gradient &&
        other.assetPath == assetPath &&
        other.url == url;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        icon.hashCode ^
        color.hashCode ^
        gradient.hashCode ^
        assetPath.hashCode ^
        url.hashCode;
  }
}
