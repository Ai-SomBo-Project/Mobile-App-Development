import 'package:flutter/material.dart';

import '../utils/app_theme.dart';
import 'inventory_search_field.dart';

class InventoryOption {
  const InventoryOption({required this.id, required this.name, this.detail});

  final int id;
  final String name;
  final String? detail;
}

class InventorySelectionField extends StatelessWidget {
  const InventorySelectionField({
    super.key,
    required this.label,
    required this.title,
    required this.searchHint,
    required this.emptyHint,
    required this.icon,
    required this.options,
    required this.selectedId,
    required this.onSelected,
  });

  final String label;
  final String title;
  final String searchHint;
  final String emptyHint;
  final IconData icon;
  final List<InventoryOption> options;
  final int? selectedId;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final selected =
        options.where((option) => option.id == selectedId).firstOrNull;
    return FormField<int>(
      initialValue: selected?.id,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: (_) => selected == null ? title : null,
      builder: (field) {
        return InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: options.isEmpty
              ? null
              : () async {
                  FocusManager.instance.primaryFocus?.unfocus();
                  final id = await showModalBottomSheet<int>(
                    context: context,
                    isScrollControlled: true,
                    useSafeArea: true,
                    clipBehavior: Clip.antiAlias,
                    shape: const RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(24)),
                    ),
                    builder: (context) => Padding(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.viewInsetsOf(context).bottom,
                      ),
                      child: _SelectionSheet(
                        title: title,
                        searchHint: searchHint,
                        options: options,
                        selectedId: selectedId,
                      ),
                    ),
                  );
                  // Closing the sheet without a choice keeps the current value.
                  if (!field.mounted || id == null) return;
                  field.didChange(id);
                  onSelected(id);
                },
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: label,
              prefixIcon: Icon(icon),
              suffixIcon: const Icon(Icons.keyboard_arrow_down),
              filled: true,
              fillColor: AppColors.cardBg,
              enabled: options.isNotEmpty,
              border: const OutlineInputBorder(),
              errorText: field.errorText,
            ),
            child: Text(
              selected?.name ?? (options.isEmpty ? emptyHint : title),
              style: selected == null
                  ? const TextStyle(color: AppColors.textGrey)
                  : null,
            ),
          ),
        );
      },
    );
  }
}

class _SelectionSheet extends StatefulWidget {
  const _SelectionSheet({
    required this.title,
    required this.searchHint,
    required this.options,
    required this.selectedId,
  });

  final String title;
  final String searchHint;
  final List<InventoryOption> options;
  final int? selectedId;

  @override
  State<_SelectionSheet> createState() => _SelectionSheetState();
}

class _SelectionSheetState extends State<_SelectionSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final query = _query.trim().toLowerCase();
    final matches = widget.options
        .where((option) => option.name.toLowerCase().contains(query))
        .toList();
    return FractionallySizedBox(
      heightFactor: 0.82,
      child: ColoredBox(
        color: AppColors.background,
        child: Column(
          children: [
            ColoredBox(
              color: AppColors.primary,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(widget.title,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      tooltip: 'Close',
                      color: Colors.white,
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: InventorySearchField(
                hintText: widget.searchHint,
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
            Expanded(
              child: matches.isEmpty
                  ? const Center(child: Text('No matches found'))
                  : ListView.separated(
                      padding: EdgeInsets.fromLTRB(
                        12,
                        0,
                        12,
                        MediaQuery.viewPaddingOf(context).bottom + 12,
                      ),
                      itemCount: matches.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final option = matches[index];
                        return Card(
                          margin: EdgeInsets.zero,
                          color: AppColors.cardBg,
                          child: ListTile(
                            selected: option.id == widget.selectedId,
                            selectedColor: AppColors.primary,
                            title: Text(option.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600)),
                            trailing: option.detail == null
                                ? (option.id == widget.selectedId
                                    ? const Icon(Icons.check)
                                    : null)
                                : Text(option.detail!),
                            onTap: () => Navigator.of(context).pop(option.id),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
