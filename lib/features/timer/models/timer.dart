import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

enum TimerStatus {
  running,
  paused,
  stopped,
  completed,
}

class Timer extends Equatable {

  const Timer({
    required this.id,
    required this.description,
    required this.projectId,
    required this.taskId,
    required this.createdAt, this.isFavorite = false,
    this.startedAt,
    this.pausedAt,
    this.completedAt,
    this.totalTime = Duration.zero,
    this.status = TimerStatus.stopped,
  });

  factory Timer.create({
    required String description,
    required String projectId,
    required String taskId,
    bool isFavorite = false,
  }) {
    return Timer(
      id: const Uuid().v4(),
      description: description,
      projectId: projectId,
      taskId: taskId,
      isFavorite: isFavorite,
      createdAt: DateTime.now(),
    );
  }

  factory Timer.fromJson(Map<String, dynamic> json) {
    return Timer(
      id: json['id'] as String,
      description: json['description'] as String,
      projectId: json['projectId'] as String,
      taskId: json['taskId'] as String,
      isFavorite: json['isFavorite'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      startedAt: json['startedAt'] != null 
          ? DateTime.parse(json['startedAt'] as String) 
          : null,
      pausedAt: json['pausedAt'] != null 
          ? DateTime.parse(json['pausedAt'] as String) 
          : null,
      completedAt: json['completedAt'] != null 
          ? DateTime.parse(json['completedAt'] as String) 
          : null,
      totalTime: Duration(seconds: json['totalTime'] as int? ?? 0),
      status: TimerStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => TimerStatus.stopped,
      ),
    );
  }
  final String id;
  final String description;
  final String projectId;
  final String taskId;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime? startedAt;
  final DateTime? pausedAt;
  final DateTime? completedAt;
  final Duration totalTime;
  final TimerStatus status;

  Timer copyWith({
    String? id,
    String? description,
    String? projectId,
    String? taskId,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? startedAt,
    DateTime? pausedAt,
    DateTime? completedAt,
    Duration? totalTime,
    TimerStatus? status,
  }) {
    return Timer(
      id: id ?? this.id,
      description: description ?? this.description,
      projectId: projectId ?? this.projectId,
      taskId: taskId ?? this.taskId,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt ?? this.startedAt,
      pausedAt: pausedAt ?? this.pausedAt,
      completedAt: completedAt ?? this.completedAt,
      totalTime: totalTime ?? this.totalTime,
      status: status ?? this.status,
    );
  }

    @override
  List<Object?> get props => [
        id,
        description,
        projectId,
        taskId,
        isFavorite,
        createdAt,
        startedAt,
        pausedAt,
        completedAt,
        totalTime,
        status,
      ];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'description': description,
      'projectId': projectId,
      'taskId': taskId,
      'isFavorite': isFavorite,
      'createdAt': createdAt.toIso8601String(),
      'startedAt': startedAt?.toIso8601String(),
      'pausedAt': pausedAt?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'totalTime': totalTime.inSeconds,
      'status': status.name,
    };
  }
}
