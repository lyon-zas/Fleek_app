# App Typography System

This directory contains the implementation of a clean Material 3 typography system for the Fleek app, based on the Figma design specifications.

## Overview

The typography system follows Material Design 3 guidelines and provides a consistent, scalable type scale that works across both light and dark themes. All typography styles use the Inter font family from Google Fonts and are designed without hardcoded colors to allow for proper theme integration.

## Typography Scale

### Display Styles
- **`displayLarge`** - 57px, Weight: 600, Height: 1.12, Letter Spacing: 0
- **`displayMedium`** - 45px, Weight: 400, Height: 1.16, Letter Spacing: 0
- **`displaySmall`** - 36px, Weight: 600, Height: 1.22, Letter Spacing: 0

### Headline Styles
- **`headlineLarge`** - 32px, Weight: 700, Height: 1.25, Letter Spacing: 0
- **`headlineMedium`** - 28px, Weight: 700, Height: 1.29, Letter Spacing: 0
- **`headlineSmall`** - 24px, Weight: 700, Height: 1.33, Letter Spacing: 0

### Title Styles
- **`titleLarge`** - 22px, Weight: 600, Height: 1.27, Letter Spacing: 0
- **`titleMedium`** - 16px, Weight: 600, Height: 1.5, Letter Spacing: 0.15
- **`titleSmall`** - 14px, Weight: 500, Height: 1.43, Letter Spacing: 0.1

### Body Styles
- **`bodyLarge`** - 16px, Weight: 400, Height: 1.5, Letter Spacing: 0.5
- **`bodyMedium`** - 14px, Weight: 400, Height: 1.43, Letter Spacing: 0.25
- **`bodySmall`** - 12px, Weight: 400, Height: 1.33, Letter Spacing: 0.4

### Label Styles
- **`labelLarge`** - 14px, Weight: 500, Height: 1.43, Letter Spacing: 0.1
- **`labelMedium`** - 12px, Weight: 400, Height: 1.33, Letter Spacing: 0.5
- **`labelSmall`** - 11px, Weight: 500, Height: 1.45, Letter Spacing: 0.5

## Key Features

- **No Hardcoded Colors**: All typography styles are designed without colors to allow proper theme integration
- **Material 3 Compliance**: Follows the official Material Design 3 typography scale
- **Inter Font Family**: Uses Inter font for excellent readability across platforms
- **Theme Integration**: Seamlessly integrates with light and dark themes
- **Helper Methods**: Provides utility methods for customization

## Usage Examples

### Basic Usage
```dart
Text(
  'Hello World',
  style: AppTextStyles.headlineLarge,
)
```

### Using Theme Text Styles
```dart
Text(
  'Hello World',
  style: Theme.of(context).textTheme.headlineLarge,
)
```

### Customizing Colors
```dart
Text(
  'Hello World',
  style: AppTextStyles.headlineLarge.copyWith(
    color: Colors.blue,
  ),
)
```

### Using Helper Methods
```dart
Text(
  'Hello World',
  style: AppTextStyles.withColor(
    AppTextStyles.headlineLarge,
    Colors.red,
  ),
)
```

### Display Text Example
```dart
Text(
  'Welcome to Fleek',
  style: AppTextStyles.displayLarge,
)
```

### Card Example
```dart
Card(
  child: Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Card Title',
          style: AppTextStyles.titleLarge,
        ),
        const SizedBox(height: 8),
        Text(
          'Card content with body text',
          style: AppTextStyles.bodyMedium,
        ),
      ],
    ),
  ),
)
```

### List Item Example
```dart
ListTile(
  title: Text(
    'List Item Title',
    style: AppTextStyles.titleMedium,
  ),
  subtitle: Text(
    'List item subtitle',
    style: AppTextStyles.bodyMedium,
  ),
)
```

## Integration with Theme

The typography system is fully integrated with the app's theme system. The `AppTheme` class automatically applies the appropriate colors for both light and dark themes.

### Theme Integration
```dart
// In your app's theme
textTheme: TextTheme(
  displayLarge: AppTextStyles.displayLarge.copyWith(
    color: AppColors.lightColorScheme.onSurface,
  ),
  // ... other styles
),
```

## Helper Methods

The `AppTextStyles` class provides helper methods for customization:

- `withColor(TextStyle style, Color color)` - Apply custom color
- `withWeight(TextStyle style, FontWeight weight)` - Apply custom font weight
- `withSize(TextStyle style, double size)` - Apply custom font size

## Font Family

All typography styles use the **Inter** font family from Google Fonts, which provides excellent readability and modern appearance across all platforms.

## Best Practices

1. **Use Semantic Styles**: Choose styles based on their semantic meaning, not just appearance
2. **Maintain Hierarchy**: Use display styles for main headings, headlines for section titles, and body styles for content
3. **Consistent Spacing**: Use the predefined line heights and letter spacing
4. **Color Adaptation**: Let the theme system handle color adaptation for light/dark modes
5. **Accessibility**: The typography system is designed with accessibility in mind

## Responsive Considerations

The typography system is designed to work well across different screen sizes. For responsive design, consider using:

- Display styles for large screens only
- Headline styles for medium screens
- Body styles for small screens

## Migration Guide

When migrating from the old typography system:

1. Replace hardcoded `TextStyle` with `AppTextStyles` references
2. Update theme text styles to use the new system
3. Test both light and dark themes
4. Verify accessibility with screen readers

## Testing

To test the typography system:

1. Verify all styles render correctly in both light and dark themes
2. Test with different text lengths
3. Verify accessibility features work properly
4. Test on different screen sizes and orientations 