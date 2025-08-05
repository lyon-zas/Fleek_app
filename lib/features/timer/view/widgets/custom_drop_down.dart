import 'package:fleek/config/app_text_styles/app_text_styles.dart';
import 'package:fleek/config/theme/theme_extensions.dart';
import 'package:flutter/material.dart';

class CustomDropdown extends StatefulWidget {
  const CustomDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    super.key,
  });
  final String label;
  final String? value;
  final List<DropdownMenuItem<String>> items;
  final ValueChanged<String?> onChanged;

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;

  void _toggleDropdown() {
    if (_overlayEntry == null) {
      _overlayEntry = _createOverlayEntry();
      Overlay.of(context).insert(_overlayEntry!);
    } else {
      _overlayEntry?.remove();
      _overlayEntry = null;
    }
  }

  OverlayEntry _createOverlayEntry() {
    final renderBox = context.findRenderObject()! as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);

    return OverlayEntry(
      builder: (context) => Stack(
        children: [
          // Backdrop to close dropdown when clicking outside
          Positioned.fill(
            child: GestureDetector(
              onTap: _toggleDropdown,
              child: Container(
                color: Colors.transparent,
              ),
            ),
          ),
          // Dropdown content
          Positioned(
            width: size.width,
            left: offset.dx,
            top: offset.dy + size.height,
            child: Material(
              elevation: 4,
              color: context.colorScheme.surface.withValues(alpha: 0.40),
              borderRadius: BorderRadius.circular(8),
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: widget.items.map((item) {
                  return InkWell(
                    onTap: () {
                      widget.onChanged(item.value);
                      _toggleDropdown();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: item.child,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: _toggleDropdown,
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            border: Border.all(color: context.colorScheme.outline, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  widget.value != null ? _getSelectedItemText() : widget.label,
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: context.colorScheme.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(
                Icons.keyboard_arrow_down,
                color: context.colorScheme.onSurface,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getSelectedItemText() {
    try {
      final selectedItem = widget.items.firstWhere(
        (item) => item.value == widget.value,
      );
      if (selectedItem.child is Text) {
        return (selectedItem.child as Text).data ?? widget.label;
      }
      return widget.label;
    } on Exception catch (_) {
      return widget.label;
    }
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    super.dispose();
  }
}
