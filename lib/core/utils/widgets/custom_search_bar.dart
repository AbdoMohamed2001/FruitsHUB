import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_app/features/home/presentation/cubits/search_cubit/search_cubit.dart';

import '../../../generated/l10n.dart';
import '../app_theme.dart';
import '../text_styles.dart';

/// The live search field on the search screen. Opens the keyboard
/// automatically and searches as you type.
class CustomSearchBar extends StatefulWidget {
  const CustomSearchBar({
    super.key,
    this.onChanged,
    this.enabled = true,
    this.autofocus = true,
  });
  final void Function(String?)? onChanged;
  final bool enabled;
  final bool autofocus;

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    widget.onChanged?.call(value);
    context.read<SearchCubit>().searchFruits(value);
    setState(() {}); // show/hide the clear button
  }

  void _clear() {
    _controller.clear();
    _onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: BorderSide(color: colors.outlineVariant, width: 1.5),
    );
    return TextField(
      controller: _controller,
      enabled: widget.enabled,
      autofocus: widget.autofocus,
      textInputAction: TextInputAction.search,
      onChanged: _onChanged,
      // Search immediately when the keyboard's search key is pressed.
      onSubmitted: (value) => context.read<SearchCubit>().search(value),
      style: TextStyles.textStyle13SemiBold.copyWith(color: colors.onSurface),
      decoration: InputDecoration(
        hintText: S.of(context).searchHint,
        hintStyle: TextStyles.textStyle13SemiBold
            .copyWith(color: colors.onSurfaceVariant),
        filled: true,
        fillColor: colors.surface,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        prefixIcon: Icon(Icons.search_rounded, color: colors.onSurfaceVariant),
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
                icon: Icon(Icons.close_rounded, color: colors.onSurfaceVariant),
                onPressed: _clear,
              ),
        border: border,
        enabledBorder: border,
        disabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: colors.primary, width: 1.5),
        ),
      ),
    );
  }
}
