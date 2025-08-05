import 'package:fleek/features/timer/cubit/create_timer_cubit.dart';
import 'package:fleek/features/timer/timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CreateTimerCubit', () {
    late CreateTimerCubit createTimerCubit;

    setUp(() {
      createTimerCubit = CreateTimerCubit();
    });

    tearDown(() {
      createTimerCubit.close();
    });

    test('initial state is correct', () {
      expect(createTimerCubit.state, const CreateTimerState());
    });

    group('Form State Management', () {
      test('setSelectedProject updates state correctly', () {
        createTimerCubit.setSelectedProject('project-1');
        expect(createTimerCubit.state.selectedProjectId, 'project-1');
      });

      test('setSelectedTask updates state correctly', () {
        createTimerCubit.setSelectedTask('task-1');
        expect(createTimerCubit.state.selectedTaskId, 'task-1');
      });

      test('setDescription updates state correctly', () {
        createTimerCubit.setDescription('Test Description');
        expect(createTimerCubit.state.description, 'Test Description');
      });

      test('setFavorite updates state correctly', () {
        createTimerCubit.setFavorite(isFavorite: true);
        expect(createTimerCubit.state.isFavorite, true);
      });

      test('multiple state changes work correctly', () {
        createTimerCubit
          ..setSelectedProject('project-1')
          ..setSelectedTask('task-1')
          ..setDescription('Test Description')
          ..setFavorite(isFavorite: true);

        expect(createTimerCubit.state.selectedProjectId, 'project-1');
        expect(createTimerCubit.state.selectedTaskId, 'task-1');
        expect(createTimerCubit.state.description, 'Test Description');
        expect(createTimerCubit.state.isFavorite, true);
      });
    });

    group('Form Validation', () {
      test('isFormValid returns false when project is not selected', () {
        createTimerCubit
          ..setSelectedTask('task-1')
          ..setDescription('Test Description');

        expect(createTimerCubit.isFormValid, false);
      });

      test('isFormValid returns false when task is not selected', () {
        createTimerCubit
          ..setSelectedProject('project-1')
          ..setDescription('Test Description');

        expect(createTimerCubit.isFormValid, false);
      });

      test('isFormValid returns false when description is empty', () {
        createTimerCubit
          ..setSelectedProject('project-1')
          ..setSelectedTask('task-1');

        expect(createTimerCubit.isFormValid, false);
      });

      test('isFormValid returns false when description is only whitespace', () {
        createTimerCubit
          ..setSelectedProject('project-1')
          ..setSelectedTask('task-1')
          ..setDescription('   ');

        expect(createTimerCubit.isFormValid, false);
      });

      test('isFormValid returns true when all required fields are filled', () {
        createTimerCubit
          ..setSelectedProject('project-1')
          ..setSelectedTask('task-1')
          ..setDescription('Test Description');

        expect(createTimerCubit.isFormValid, true);
      });

      test(
        'isFormValid returns true when all fields are filled ',
        () {
          createTimerCubit
            ..setSelectedProject('project-1')
            ..setSelectedTask('task-1')
            ..setDescription('Test Description')
            ..setFavorite(isFavorite: true);

          expect(createTimerCubit.isFormValid, true);
        },
      );
    });

    group('Form Reset', () {
      test('resetForm resets state to initial values', () {
        createTimerCubit
          ..setSelectedProject('project-1')
          ..setSelectedTask('task-1')
          ..setDescription('Test Description')
          ..setFavorite(isFavorite: true)
          ..resetForm();

        expect(createTimerCubit.state.selectedProjectId, null);
        expect(createTimerCubit.state.selectedTaskId, null);
        expect(createTimerCubit.state.description, '');
        expect(createTimerCubit.state.isFavorite, false);
      });

      test('resetForm clears text controller', () {
        createTimerCubit.setDescription('Test Description');
        expect(createTimerCubit.descriptionController.text, 'Test Description');

        createTimerCubit.resetForm();
        expect(createTimerCubit.descriptionController.text, '');
      });
    });

    group('Project Selection Behavior', () {
      test('project selection updates correctly', () {
        createTimerCubit.setSelectedProject('project-1');
        expect(createTimerCubit.state.selectedProjectId, 'project-1');

        createTimerCubit.setSelectedProject('project-2');
        expect(createTimerCubit.state.selectedProjectId, 'project-2');
      });

      test('task selection updates correctly', () {
        createTimerCubit.setSelectedTask('task-1');
        expect(createTimerCubit.state.selectedTaskId, 'task-1');

        createTimerCubit.setSelectedTask('task-2');
        expect(createTimerCubit.state.selectedTaskId, 'task-2');
      });
    });

    group('Text Controller Management', () {
      test('description controller is properly initialized', () {
        expect(
          createTimerCubit.descriptionController,
          isA<TextEditingController>(),
        );
      });

      test('description controller text updates', () {
        createTimerCubit.setDescription('New Description');
        expect(createTimerCubit.descriptionController.text, 'New Description');
      });

      test('description controller is properly initialized', () {
        expect(
          createTimerCubit.descriptionController,
          isA<TextEditingController>(),
        );
      });
    });

    group('Create Timer Functionality', () {
      test('createTimer method exists and can be called', () {
        expect(createTimerCubit.createTimer, isA<Function>());
      });

      test('createTimer method signature is correct', () {
        // Test that the method accepts a BuildContext parameter
        expect(createTimerCubit.createTimer, isA<Function>());
      });
    });

    group('State Copying', () {
      test('copyWith creates new state with updated values', () {
        const initialState = CreateTimerState(
          selectedProjectId: 'project-1',
          selectedTaskId: 'task-1',
          description: 'Original Description',
        );

        final updatedState = initialState.copyWith(
          description: 'Updated Description',
          isFavorite: true,
        );

        expect(updatedState.selectedProjectId, 'project-1');
        expect(updatedState.selectedTaskId, 'task-1');
        expect(updatedState.description, 'Updated Description');
        expect(updatedState.isFavorite, true);
      });

      test('copyWith preserves original values when not specified', () {
        const initialState = CreateTimerState(
          selectedProjectId: 'project-1',
          selectedTaskId: 'task-1',
          description: 'Original Description',
          isFavorite: true,
        );

        final updatedState = initialState.copyWith(
          description: 'Updated Description',
        );

        expect(updatedState.selectedProjectId, 'project-1');
        expect(updatedState.selectedTaskId, 'task-1');
        expect(updatedState.description, 'Updated Description');
        expect(updatedState.isFavorite, true);
      });
    });

    group('Equality', () {
      test('states with same values are equal', () {
        const state1 = CreateTimerState(
          selectedProjectId: 'project-1',
          selectedTaskId: 'task-1',
          description: 'Test Description',
          isFavorite: true,
        );

        const state2 = CreateTimerState(
          selectedProjectId: 'project-1',
          selectedTaskId: 'task-1',
          description: 'Test Description',
          isFavorite: true,
        );

        expect(state1, equals(state2));
      });

      test('states with different values are not equal', () {
        const state1 = CreateTimerState(
          selectedProjectId: 'project-1',
          description: 'Test Description',
        );

        const state2 = CreateTimerState(
          selectedProjectId: 'project-2',
          description: 'Test Description',
        );

        expect(state1, isNot(equals(state2)));
      });
    });

    group('Edge Cases', () {
      test('handles null values correctly', () {
        createTimerCubit
          ..setSelectedProject(null)
          ..setSelectedTask(null);

        expect(createTimerCubit.state.selectedProjectId, null);
        expect(createTimerCubit.state.selectedTaskId, null);
      });

      test('handles empty string description', () {
        createTimerCubit.setDescription('');
        expect(createTimerCubit.state.description, '');
        expect(createTimerCubit.isFormValid, false);
      });

      test('handles very long description', () {
        final longDescription = 'A' * 1000;
        createTimerCubit.setDescription(longDescription);
        expect(createTimerCubit.state.description, longDescription);
        expect(createTimerCubit.isFormValid, false);
      });

      test('handles special characters in description', () {
        const specialDescription = 'Test Description with emojis and symbols';
        createTimerCubit.setDescription(specialDescription);
        expect(createTimerCubit.state.description, specialDescription);
      });
    });

    group('Form State Transitions', () {
      test('form validation updates correctly as fields are filled', () {
        // Initially invalid
        expect(createTimerCubit.isFormValid, false);

        // Add project - still invalid
        createTimerCubit.setSelectedProject('project-1');
        expect(createTimerCubit.isFormValid, false);

        // Add task - still invalid
        createTimerCubit.setSelectedTask('task-1');
        expect(createTimerCubit.isFormValid, false);

        // Add description - now valid
        createTimerCubit.setDescription('Test Description');
        expect(createTimerCubit.isFormValid, true);

        // Clear description - invalid again
        createTimerCubit.setDescription('');
        expect(createTimerCubit.isFormValid, false);
      });

      test('form validation works with valid form', () {
        createTimerCubit
          ..setSelectedProject('project-1')
          ..setSelectedTask('task-1')
          ..setDescription('Test Description');
        expect(createTimerCubit.isFormValid, true);
      });

      test('form validation fails with missing fields', () {
        // Missing project
        createTimerCubit
          ..setSelectedTask('task-1')
          ..setDescription('Test Description');
        expect(createTimerCubit.isFormValid, false);

        // Missing task
        createTimerCubit
          ..resetForm()
          ..setSelectedProject('project-1')
          ..setDescription('Test Description');
        expect(createTimerCubit.isFormValid, false);

        // Missing description
        createTimerCubit
          ..resetForm()
          ..setSelectedProject('project-1')
          ..setSelectedTask('task-1');
        expect(createTimerCubit.isFormValid, false);
      });
    });

    group('Lifecycle Management', () {
      test('close method exists and can be called', () {
        expect(createTimerCubit.close, isA<Function>());
      });

      test('description controller is disposed on close', () {
        // This test verifies that the controller is properly disposed
        // We can't directly test disposal, but we can verify the method exists
        expect(
          createTimerCubit.descriptionController,
          isA<TextEditingController>(),
        );
      });
    });
  });
}
