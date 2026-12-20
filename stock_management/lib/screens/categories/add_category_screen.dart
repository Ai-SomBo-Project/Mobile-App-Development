import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import '../../providers/categories_provider.dart';
import '../../utils/message.dart';
import '../../models/category_model.dart';

class AddCategoryScreen extends ConsumerStatefulWidget {
  //parameter category
  const AddCategoryScreen({super.key, this.category});

  final CategoryModel? category;

  @override
  ConsumerState<AddCategoryScreen> createState() => _AddCategoryScreenState();
}

class _AddCategoryScreenState extends ConsumerState<AddCategoryScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.category?.name ?? '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [_buildScaffold(), if (_saving) _buildCoverLoading()],
    );
  }

  Widget _buildScaffold() {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category == null ? 'Add Category' : 'Edit Category'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                label: Text("Category Name"),
                border: OutlineInputBorder(),
              ),
              validator: (text) {
                if (text == null || text.trim().isEmpty) {
                  return 'Please enter a category name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            FilledButton(
                onPressed: _saving
                    ? null
                    : () async {
                        if (_formKey.currentState?.validate() != true) return;

                        final name = _nameController.text.trim();
                        setState(() {
                          _saving = true;
                        });

                        try {
                          //add new category widget.category = null , edit category widget.category != null
                          final category = widget.category;
                          final notifier =
                              ref.read(categoriesProvider.notifier);

                          if (category == null) {
                            await notifier.addCategory(name);
                            if (!mounted) return;
                            showSnackBar(
                                context, 'Category added successfully');
                            _nameController.clear();
                          } else {
                            await notifier.updateCategory(category.id, name);
                            if (!mounted) return;
                            Navigator.of(context).pop();
                          }
                        } catch (e) {
                          if (!mounted) return;
                          showSnackBar(context, 'Failed to add category');
                        } finally {
                          if (mounted) {
                            setState(() {
                              _saving = false;
                            });
                          }
                        }
                      },
                child: Text(_saving ? 'Saving...' : 'Save'))
          ],
        ),
      ),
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
                'Saving category...',
                style: TextStyle(
                  inherit: false,
                  color: Colors.white,
                  fontSize: 16,
                  decoration: TextDecoration.none,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
