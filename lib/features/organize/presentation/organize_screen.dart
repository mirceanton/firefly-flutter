import 'package:flutter/material.dart';

import '../../categories/presentation/categories_screen.dart';
import '../../tags/presentation/tags_screen.dart';

/// Hosts the Categories and Tags management pages as tabs under one nav
/// destination, so each stays a full, dedicated page (own list, own FAB,
/// own CRUD) without needing two separate slots in the bottom nav / rail.
class OrganizeScreen extends StatelessWidget {
  const OrganizeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Organize'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Categories'),
              Tab(text: 'Tags'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [CategoriesScreen(), TagsScreen()],
        ),
      ),
    );
  }
}
