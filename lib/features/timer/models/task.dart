import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

class Task extends Equatable {
  const Task({
    required this.id,
    required this.name,
    required this.projectId,
    required this.createdAt,
    this.timers = const [],
    this.description,
    this.deadline,
    this.assignedTo,
  });

  factory Task.create({
    required String name,
    required String projectId,
    String? description,
    DateTime? deadline,
    String? assignedTo,
    List<Timer> timers = const [],
  }) {
    return Task(
      id: const Uuid().v4(),
      name: name,
      description: description,
      projectId: projectId,
      deadline: deadline,
      assignedTo: assignedTo,
      createdAt: DateTime.now(),
      timers: timers,
    );
  }

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      projectId: json['projectId'] as String,
      deadline: json['deadline'] != null
          ? DateTime.parse(json['deadline'] as String)
          : null,
      assignedTo: json['assignedTo'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
  final String id;
  final String name;
  final String? description;
  final String projectId;
  final DateTime? deadline;
  final List<Timer> timers;
  final String? assignedTo;
  final DateTime createdAt;

  Task copyWith({
    String? id,
    String? name,
    String? description,
    String? projectId,
    DateTime? deadline,
    String? assignedTo,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      projectId: projectId ?? this.projectId,
      deadline: deadline ?? this.deadline,
      assignedTo: assignedTo ?? this.assignedTo,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    projectId,
    deadline,
    assignedTo,
    createdAt,
  ];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'projectId': projectId,
      'deadline': deadline?.toIso8601String(),
      'assignedTo': assignedTo,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
