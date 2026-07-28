import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';

/// Categories are typically few enough (tens, not thousands) that a single
/// generously-sized page covers everyone — no need for the infinite-scroll
/// machinery the transaction list uses.
final categoriesListProvider = FutureProvider.autoDispose<List<CategoryRead>>((
  ref,
) async {
  try {
    final response = await ref
        .watch(categoriesApiProvider)
        .listCategory(limit: 200);
    final categories = response.data?.data.toList() ?? [];
    categories.sort(
      (a, b) => a.attributes.name.toLowerCase().compareTo(
        b.attributes.name.toLowerCase(),
      ),
    );
    return categories;
  } on DioException catch (e) {
    throw FireflyException.fromDioException(e);
  }
});
