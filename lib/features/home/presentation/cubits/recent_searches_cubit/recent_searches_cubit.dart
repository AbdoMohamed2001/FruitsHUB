import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/search/recent_searches_storage.dart';

/// Recent searches shown on the search screen while the box is empty.
class RecentSearchesCubit extends Cubit<List<String>> {
  RecentSearchesCubit() : super(RecentSearchesStorage.read());

  Future<void> add(String query) async {
    final list = await RecentSearchesStorage.add(query);
    if (!isClosed) emit(list);
  }

  Future<void> remove(String query) async =>
      emit(await RecentSearchesStorage.remove(query));

  Future<void> clearAll() async {
    await RecentSearchesStorage.clear();
    emit(const []);
  }
}
