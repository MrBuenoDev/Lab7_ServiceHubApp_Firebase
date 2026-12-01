import 'package:flutter/material.dart';
import '../models/service_item.dart';

class ServiceFormDialog extends StatefulWidget {
  final ServiceItem? existingItem;
  final Future<void> Function(String title, String description, String iconKey)
      onSave;

  const ServiceFormDialog({
    super.key,
    this.existingItem,
    required this.onSave,
  });

  @override
  State<ServiceFormDialog> createState() => _ServiceFormDialogState();
}

class _ServiceFormDialogState extends State<ServiceFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  late String _selectedIconKey;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.existingItem?.title ?? '');
    _descCtrl =
        TextEditingController(text: widget.existingItem?.description ?? '');
    _selectedIconKey = widget.existingItem?.iconKey ?? 'build';
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await widget.onSave(_titleCtrl.text, _descCtrl.text, _selectedIconKey);
      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existingItem != null;

    return AlertDialog(
      title: Text(isEditing ? 'Edit Service' : 'Add New Service'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Service Title'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Service title is required'
                    : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Description is required'
                    : null,
              ),
              const SizedBox(height: 16),
              Text(
                'Select Icon',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ServiceItem.iconOptions.entries.map((entry) {
                  final selected = entry.key == _selectedIconKey;
                  return ChoiceChip(
                    label: Icon(entry.value, size: 20),
                    selected: selected,
                    onSelected: (_) =>
                        setState(() => _selectedIconKey = entry.key),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: Text(_saving ? 'Saving...' : (isEditing ? 'Update' : 'Create')),
        ),
      ],
    );
  }
}