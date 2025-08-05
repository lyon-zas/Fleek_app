import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

class Project extends Equatable {
  const Project({
    required this.id,
    required this.name,
    required this.color,
    required this.createdAt,
    this.description,
  });

  factory Project.create({
    required String name,
    required String color,
    String? description,
  }) {
    return Project(
      id: const Uuid().v4(),
      name: name,
      description: description,
      color: color,
      createdAt: DateTime.now(),
    );
  }

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      color: json['color'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
  final String id;
  final String name;
  final String? description;
  final String color;
  final DateTime createdAt;

  Project copyWith({
    String? id,
    String? name,
    String? description,
    String? color,
    DateTime? createdAt,
  }) {
    return Project(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, name, description, color, createdAt];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'color': color,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
