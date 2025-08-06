import 'package:fleek/features/timer/models/project.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Project', () {
    final testDate = DateTime(2023);

    final testProject = Project(
      id: 'test-id',
      name: 'Test Project',
      color: '#FF0000',
      createdAt: testDate,
      description: 'Test Description',
    );

    final testProjectWithoutDescription = Project(
      id: 'test-id-2',
      name: 'Test Project 2',
      color: '#00FF00',
      createdAt: testDate,
    );

    test('creates project with all properties', () {
      expect(testProject.id, equals('test-id'));
      expect(testProject.name, equals('Test Project'));
      expect(testProject.color, equals('#FF0000'));
      expect(testProject.description, equals('Test Description'));
      expect(testProject.createdAt, equals(testDate));
    });

    test('creates project without description', () {
      expect(testProjectWithoutDescription.id, equals('test-id-2'));
      expect(testProjectWithoutDescription.name, equals('Test Project 2'));
      expect(testProjectWithoutDescription.color, equals('#00FF00'));
      expect(testProjectWithoutDescription.description, isNull);
      expect(testProjectWithoutDescription.createdAt, equals(testDate));
    });

    test('Project.create factory creates project with UUID', () {
      final project = Project.create(
        name: 'New Project',
        color: '#0000FF',
        description: 'New Description',
      );

      expect(project.name, equals('New Project'));
      expect(project.color, equals('#0000FF'));
      expect(project.description, equals('New Description'));
      expect(project.id, isNotEmpty);
      expect(project.createdAt, isNotNull);
      expect(project.createdAt, isA<DateTime>());
    });

    test('Project.create factory creates project without description', () {
      final project = Project.create(
        name: 'New Project',
        color: '#0000FF',
      );

      expect(project.name, equals('New Project'));
      expect(project.color, equals('#0000FF'));
      expect(project.description, isNull);
      expect(project.id, isNotEmpty);
      expect(project.createdAt, isNotNull);
    });

    test('Project.fromJson creates project from JSON', () {
      final json = {
        'id': 'json-id',
        'name': 'JSON Project',
        'color': '#FFFF00',
        'description': 'JSON Description',
        'createdAt': '2023-01-01T00:00:00.000Z',
      };

      final project = Project.fromJson(json);

      expect(project.id, equals('json-id'));
      expect(project.name, equals('JSON Project'));
      expect(project.color, equals('#FFFF00'));
      expect(project.description, equals('JSON Description'));
      expect(project.createdAt, isA<DateTime>());
    });

    test('Project.fromJson creates project without description', () {
      final json = {
        'id': 'json-id-2',
        'name': 'JSON Project 2',
        'color': '#FFFF00',
        'createdAt': '2023-01-01T00:00:00.000Z',
      };

      final project = Project.fromJson(json);

      expect(project.id, equals('json-id-2'));
      expect(project.name, equals('JSON Project 2'));
      expect(project.color, equals('#FFFF00'));
      expect(project.description, isNull);
      expect(project.createdAt, isA<DateTime>());
    });

    test('copyWith returns new instance with updated values', () {
      final updatedProject = testProject.copyWith(
        name: 'Updated Project',
        color: '#00FFFF',
        description: 'Updated Description',
      );

      expect(updatedProject.id, equals(testProject.id));
      expect(updatedProject.name, equals('Updated Project'));
      expect(updatedProject.color, equals('#00FFFF'));
      expect(updatedProject.description, equals('Updated Description'));
      expect(updatedProject.createdAt, equals(testProject.createdAt));
    });

    test('copyWith returns new instance with partial updates', () {
      final updatedProject = testProject.copyWith(
        name: 'Updated Project',
      );

      expect(updatedProject.id, equals(testProject.id));
      expect(updatedProject.name, equals('Updated Project'));
      expect(updatedProject.color, equals(testProject.color));
      expect(updatedProject.description, equals(testProject.description));
      expect(updatedProject.createdAt, equals(testProject.createdAt));
    });

    test('copyWith returns new instance with updated description', () {
      final updatedProject = testProject.copyWith(
        description: 'Updated Description',
      );

      expect(updatedProject.id, equals(testProject.id));
      expect(updatedProject.name, equals(testProject.name));
      expect(updatedProject.color, equals(testProject.color));
      expect(updatedProject.description, equals('Updated Description'));
      expect(updatedProject.createdAt, equals(testProject.createdAt));
    });

    test('copyWith returns new instance with updated id', () {
      final updatedProject = testProject.copyWith(
        id: 'new-id',
      );

      expect(updatedProject.id, equals('new-id'));
      expect(updatedProject.name, equals(testProject.name));
      expect(updatedProject.color, equals(testProject.color));
      expect(updatedProject.description, equals(testProject.description));
      expect(updatedProject.createdAt, equals(testProject.createdAt));
    });

    test('copyWith returns new instance with updated createdAt', () {
      final newDate = DateTime(2024);
      final updatedProject = testProject.copyWith(
        createdAt: newDate,
      );

      expect(updatedProject.id, equals(testProject.id));
      expect(updatedProject.name, equals(testProject.name));
      expect(updatedProject.color, equals(testProject.color));
      expect(updatedProject.description, equals(testProject.description));
      expect(updatedProject.createdAt, equals(newDate));
    });

    test('props contains all properties', () {
      final props = testProject.props;

      expect(props, contains(testProject.id));
      expect(props, contains(testProject.name));
      expect(props, contains(testProject.description));
      expect(props, contains(testProject.color));
      expect(props, contains(testProject.createdAt));
    });

    test('toJson returns correct JSON structure', () {
      final json = testProject.toJson();

      expect(json['id'], equals(testProject.id));
      expect(json['name'], equals(testProject.name));
      expect(json['description'], equals(testProject.description));
      expect(json['color'], equals(testProject.color));
      expect(
        json['createdAt'],
        equals(testProject.createdAt.toIso8601String()),
      );
    });

    test('toJson handles null description', () {
      final project = Project(
        id: 'test-id',
        name: 'Test Project',
        color: '#FF0000',
        createdAt: testDate,
      );

      final json = project.toJson();

      expect(json['id'], equals('test-id'));
      expect(json['name'], equals('Test Project'));
      expect(json['color'], equals('#FF0000'));
      expect(json['description'], isNull);
    });

    test('equality works correctly', () {
      final project1 = Project(
        id: 'same-id',
        name: 'Same Project',
        color: '#FF0000',
        createdAt: testDate,
        description: 'Same Description',
      );

      final project2 = Project(
        id: 'same-id',
        name: 'Same Project',
        color: '#FF0000',
        createdAt: testDate,
        description: 'Same Description',
      );

      final project3 = Project(
        id: 'different-id',
        name: 'Same Project',
        color: '#FF0000',
        createdAt: testDate,
        description: 'Same Description',
      );

      expect(project1, equals(project2));
      expect(project1, isNot(equals(project3)));
    });

    test('hashCode is consistent', () {
      final project1 = Project(
        id: 'same-id',
        name: 'Same Project',
        color: '#FF0000',
        createdAt: testDate,
        description: 'Same Description',
      );

      final project2 = Project(
        id: 'same-id',
        name: 'Same Project',
        color: '#FF0000',
        createdAt: testDate,
        description: 'Same Description',
      );

      expect(project1.hashCode, equals(project2.hashCode));
    });

    test('toString contains project information', () {
      final project = Project(
        id: 'test-id',
        name: 'Test Project',
        color: '#FF0000',
        createdAt: testDate,
        description: 'Test Description',
      );

      final string = project.toString();
      expect(string, contains('test-id'));
      expect(string, contains('Test Project'));
      expect(string, contains('#FF0000'));
      expect(string, contains('Test Description'));
    });

    test('handles special characters in name', () {
      final project = Project.create(
        name: r'Project @#$%^&*()',
        color: '#FF0000',
        description: 'Special chars',
      );

      expect(project.name, equals(r'Project @#$%^&*()'));
      expect(project.description, equals('Special chars'));
    });

    test('handles very long name', () {
      final longName = 'A' * 1000;
      final project = Project.create(
        name: longName,
        color: '#FF0000',
      );

      expect(project.name, equals(longName));
    });

    test('handles empty name', () {
      final project = Project.create(
        name: '',
        color: '#FF0000',
      );

      expect(project.name, equals(''));
    });

    test('handles empty color', () {
      final project = Project.create(
        name: 'Test Project',
        color: '',
      );

      expect(project.color, equals(''));
    });

    test('handles special characters in color', () {
      final project = Project.create(
        name: 'Test Project',
        color: '#FF00FF',
      );

      expect(project.color, equals('#FF00FF'));
    });

    test('handles very long description', () {
      final longDescription = 'A' * 1000;
      final project = Project.create(
        name: 'Test Project',
        color: '#FF0000',
        description: longDescription,
      );

      expect(project.description, equals(longDescription));
    });

    test('handles empty description', () {
      final project = Project.create(
        name: 'Test Project',
        color: '#FF0000',
        description: '',
      );

      expect(project.description, equals(''));
    });

    test('handles special characters in description', () {
      final project = Project.create(
        name: 'Test Project',
        color: '#FF0000',
        description: r'Description with @#$%^&*()',
      );

      expect(project.description, equals(r'Description with @#$%^&*()'));
    });

    test('fromJson handles malformed JSON gracefully', () {
      final json = {
        'id': 'test-id',
        'name': 'Test Project',
        'color': '#FF0000',
        'createdAt': 'invalid-date',
      };

      expect(() => Project.fromJson(json), throwsA(isA<FormatException>()));
    });

    test('fromJson handles missing required fields', () {
      final json = {
        'id': 'test-id',
        'name': 'Test Project',
        // Missing color and createdAt
      };

      expect(() => Project.fromJson(json), throwsA(isA<TypeError>()));
    });

    test('copyWith creates completely new instance', () {
      final original = testProject;
      final copied = original.copyWith(name: 'New Name');

      expect(copied, isNot(same(original)));
      expect(copied.name, equals('New Name'));
      expect(original.name, equals('Test Project')); // Original unchanged
    });
  });
}
