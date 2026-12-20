import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import '../../widgets/inventory_search_field.dart';
import 'package:stock_management/providers/categories_provider.dart';
import 'package:stock_management/utils/app_theme.dart';
import 'package:stock_management/widgets/rounded_screen.dart';
import '../../models/category_model.dart';
import '../../utils/delete_message.dart';
import '../../utils/message.dart';

import 'add_category_screen.dart';

class CategoriesScreen extends ConsumerStatefulWidget {
  const CategoriesScreen({super.key});

  @override
  ConsumerState<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends ConsumerState<CategoriesScreen> {
  String _query = '';
  bool _deleting = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [_buildScaffold(), if (_deleting) _buildCoverLoading()],
    );
  }

  Widget _buildScaffold() {
    final categoires = ref.watch(categoriesProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
      ),
      body: RoundedScreenBody(
          child: categoires.when(
        error: (error, stackTrace) => const Center(
          child: Text('Could not load categories'),
        ),
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        data: (categories) {
          // if (items.isEmpty) {
          //   return const Center(
          //     child: Text('No categories yet'),
          //   );
          // }
          final query = _query.trim().toLowerCase();
          final matches = categories
              .where((category) => category.name.toLowerCase().contains(query))
              .toList();
          return RefreshIndicator(
            onRefresh: () async {
              await ref.watch(categoriesProvider.future);
            },
            child: ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                separatorBuilder: (context, index) => const SizedBox(
                      height: 6,
                    ),
                //if it's emty
                itemCount: matches.isEmpty ? 2 : matches.length + 1,
                itemBuilder: (context, index) {
                  // if (items.isEmpty) {
                  //   return const Center(
                  //     child: Text('No categories yet'),
                  //   );
                  // }
                  if (index == 0) {
                    return _buildSearchBar();
                  }
                  if (matches.isEmpty) {
                    return Center(
                      child: Text(
                        categories.isEmpty
                            ? 'No categories yet'
                            : 'No matching categories',
                      ),
                    );
                  }

                  //category add define use add or edit category screen
                  final category = matches[index - 1];
                  return _buildCategoryCard(category);
                }),
          );
        },
      )),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add category',
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              //build new AddCategoryScreen not set category so widget .category will be null
              builder: (context) => const AddCategoryScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCategoryCard(CategoryModel category) {
    return Card(
        color: AppColors.cardBg,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(12)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 6, 8),
          child: Row(
            children: [
              Expanded(
                  child: Text(
                category.name,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              )),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (context) =>
                              //give argument category to AddCategoryScreen to edit category
                              //widget.category will not be null
                              AddCategoryScreen(category: category),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.edit_outlined,
                    ),
                    iconSize: 21,
                    color: AppColors.action,
                  ),
                  IconButton(
                    onPressed: () async {
                      // Show a confirmation dialog and wait for the user's decision
                      final confirmed = await showDeleteConfirmation(
                        context,
                        title: 'Delete Category',
                        message:
                            'Are you sure you want to delete this category?',
                      );

                      // Stop if the widget is disposed, the user did not confirm,
                      // or another delete operation is already running
                      if (!mounted || confirmed != true || _deleting) return;

                      // Set deleting state to true to prevent multiple delete requests.
                      setState(() => _deleting = true);

                      try {
                        await ref
                            .read(categoriesProvider.notifier)
                            .deleteCategory(category.id);

                        // Check whether the widget is still mounted before using context.
                        if (!mounted) return;
                        showSnackBar(context, 'Category deleted');
                      } catch (_) {
                        if (!mounted) return;
                        showSnackBar(context, 'Could not delete category');
                      } finally {
                        // Reset the deleting state after the operation finishes.
                        if (mounted) setState(() => _deleting = false);
                      }
                    },
                    icon: const Icon(Icons.delete_outline),
                    color: AppColors.error,
                    iconSize: 21,
                  )
                ],
              )
            ],
          ),
        ));
  }

  Widget _buildSearchBar() {
    return InventorySearchField(
      hintText: 'Search category',
      onChanged: (value) => setState(() => _query = value),
    );
  }

  Widget _buildCoverLoading() {
    return Positioned.fill(
      child: Container(
        alignment: AlignmentGeometry.center,
        color: Colors.black45,
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            Padding(
              padding: EdgeInsets.all(8),
              child: Text(
                'Deleting category...',
                style: TextStyle(
                  inherit: false,
                  color: Colors.white,
                  fontSize: 16,
                  decoration: TextDecoration.none,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
