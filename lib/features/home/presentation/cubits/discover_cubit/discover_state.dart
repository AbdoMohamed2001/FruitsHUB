part of 'discover_cubit.dart';

/// One horizontal row on the Discover screen.
class DiscoverSection {
  const DiscoverSection({required this.title, required this.products});

  /// Resolved in the widget with `S.of(context)` so it rebuilds when the
  /// app language changes.
  final String Function(S s) title;

  /// Full list for "See all"; the row itself shows only the first few.
  final List<ProductEntity> products;
}

sealed class DiscoverState {
  const DiscoverState();
}

final class DiscoverLoading extends DiscoverState {
  const DiscoverLoading();
}

final class DiscoverFailure extends DiscoverState {
  const DiscoverFailure(this.message);
  final String message;
}

final class DiscoverSuccess extends DiscoverState {
  const DiscoverSuccess(this.sections);
  final List<DiscoverSection> sections;
}
