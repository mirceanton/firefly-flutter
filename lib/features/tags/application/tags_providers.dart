import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';

/// Same "small enough to fetch in one page" reasoning as categories — see
/// categories_providers.dart.
final tagsListProvider = FutureProvider.autoDispose<List<TagRead>>((ref) async {
  try {
    final response = await ref.watch(tagsApiProvider).listTag(limit: 200);
    final tags = response.data?.data.toList() ?? [];
    tags.sort(
      (a, b) => a.attributes.tag.toLowerCase().compareTo(
        b.attributes.tag.toLowerCase(),
      ),
    );
    return tags;
  } on DioException catch (e) {
    throw FireflyException.fromDioException(e);
  }
});
