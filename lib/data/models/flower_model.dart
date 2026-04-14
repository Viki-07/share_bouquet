import 'package:equatable/equatable.dart';

class FlowerModel extends Equatable {
  final String id;
  final String type;
  final String color;
  final double x; // Position in canvas
  final double y; // Position in canvas
  final double rotation; // Rotation angle
  final double scale; // Size scale

  const FlowerModel({
    required this.id,
    required this.type,
    required this.color,
    required this.x,
    required this.y,
    this.rotation = 0.0,
    this.scale = 1.0,
  });

  FlowerModel copyWith({
    String? id,
    String? type,
    String? color,
    double? x,
    double? y,
    double? rotation,
    double? scale,
  }) {
    return FlowerModel(
      id: id ?? this.id,
      type: type ?? this.type,
      color: color ?? this.color,
      x: x ?? this.x,
      y: y ?? this.y,
      rotation: rotation ?? this.rotation,
      scale: scale ?? this.scale,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'color': color,
      'x': x,
      'y': y,
      'rotation': rotation,
      'scale': scale,
    };
  }

  factory FlowerModel.fromJson(Map<String, dynamic> json) {
    return FlowerModel(
      id: json['id'] as String,
      type: json['type'] as String,
      color: json['color'] as String,
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      rotation: (json['rotation'] as num?)?.toDouble() ?? 0.0,
      scale: (json['scale'] as num?)?.toDouble() ?? 1.0,
    );
  }

  @override
  List<Object?> get props => [id, type, color, x, y, rotation, scale];
}
