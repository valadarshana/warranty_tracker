import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';

/// Debounced search field (SRS: SearchBarWidget).
class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({
    super.key,
    required this.initialValue,
    required this.onChanged,
    this.trailing = const [],
  });

  final String initialValue;
  final ValueChanged<String> onChanged;
  final List<Widget> trailing;

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initialValue,
  );
  Timer? _debounce;

  @override
  void didUpdateWidget(covariant SearchBarWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reflect external resets (e.g. "Clear all" or a dashboard shortcut).
    if (widget.initialValue != _controller.text &&
        _debounce?.isActive != true) {
      _controller.text = widget.initialValue;
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    setState(() {});
    _debounce?.cancel();
    _debounce = Timer(
      AppConstants.searchDebounce,
      () => widget.onChanged(value),
    );
  }

  void _clear() {
    _debounce?.cancel();
    _controller.clear();
    setState(() {});
    widget.onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      controller: _controller,
      hintText: AppStrings.searchHint,
      leading: const Icon(Icons.search),
      elevation: const WidgetStatePropertyAll(0),
      onChanged: _onChanged,
      textInputAction: TextInputAction.search,
      trailing: [
        if (_controller.text.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.close),
            tooltip: 'Clear search',
            onPressed: _clear,
          ),
        ...widget.trailing,
      ],
    );
  }
}
