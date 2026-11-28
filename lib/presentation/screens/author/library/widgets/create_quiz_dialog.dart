import 'package:flutter/material.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';

/// Modal dialog / bottom sheet to edit or create quiz settings.
class CreateQuizDialog extends StatefulWidget {
  const CreateQuizDialog({
    super.key,
    this.existingQuiz,
  });

  final QuizCollection? existingQuiz;

  @override
  State<CreateQuizDialog> createState() => _CreateQuizDialogState();
}

class _CreateQuizDialogState extends State<CreateQuizDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  late final TextEditingController _categoryController;
  late final TextEditingController _timeLimitController;
  late final TextEditingController _passingScoreController;

  bool _shuffleQuestions = false;
  bool _allowReview = true;
  String _status = 'draft';

  @override
  void initState() {
    super.initState();
    final q = widget.existingQuiz;
    _titleController = TextEditingController(text: q?.title ?? '');
    _descController = TextEditingController(text: q?.description ?? '');
    _categoryController = TextEditingController(text: q?.categoryTag ?? '');
    _timeLimitController = TextEditingController(
      text: q?.timeLimitSeconds != null ? '${q!.timeLimitSeconds! ~/ 60}' : '',
    );
    _passingScoreController = TextEditingController(
      text: '${q?.passingScorePercent ?? 70}',
    );
    _shuffleQuestions = q?.shuffleQuestions ?? false;
    _allowReview = q?.allowReview ?? true;
    _status = q?.status ?? 'draft';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _categoryController.dispose();
    _timeLimitController.dispose();
    _passingScoreController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final minutes = int.tryParse(_timeLimitController.text.trim());
    final passingScore =
        int.tryParse(_passingScoreController.text.trim()) ?? 70;

    Navigator.of(context).pop({
      'title': _titleController.text.trim(),
      'description': _descController.text.trim().isEmpty
          ? null
          : _descController.text.trim(),
      'categoryTag': _categoryController.text.trim().isEmpty
          ? null
          : _categoryController.text.trim(),
      'timeLimitSeconds': minutes != null && minutes > 0 ? minutes * 60 : null,
      'passingScorePercent': passingScore,
      'shuffleQuestions': _shuffleQuestions,
      'allowReview': _allowReview,
      'status': _status,
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existingQuiz == null ? 'New Quiz' : 'Quiz Settings'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Quiz Title *',
                  hintText: 'e.g. Chapter 3 Biology Review',
                ),
                validator: (val) {
                  if (val == null || val.trim().isEmpty) {
                    return 'Title is required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descController,
                decoration: const InputDecoration(
                  labelText: 'Description (optional)',
                  hintText: 'Brief summary of the quiz topic',
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(
                  labelText: 'Category / Tag (optional)',
                  hintText: 'e.g. Science, Grade 10',
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _timeLimitController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Time Limit (mins)',
                        hintText: 'Blank = no limit',
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _passingScoreController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Pass Score (%)',
                        hintText: 'e.g. 70',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _status,
                decoration: const InputDecoration(labelText: 'Status'),
                items: const [
                  DropdownMenuItem(value: 'draft', child: Text('Draft')),
                  DropdownMenuItem(value: 'ready', child: Text('Ready for Assessment')),
                  DropdownMenuItem(value: 'archived', child: Text('Archived')),
                ],
                onChanged: (val) {
                  if (val != null) setState(() => _status = val);
                },
              ),
              const SizedBox(height: 8),
              SwitchListTile(
                title: const Text('Shuffle Questions'),
                subtitle: const Text('Randomize order for each attempt'),
                value: _shuffleQuestions,
                contentPadding: EdgeInsets.zero,
                onChanged: (val) => setState(() => _shuffleQuestions = val),
              ),
              SwitchListTile(
                title: const Text('Allow Review'),
                subtitle: const Text('Students can review answers after submission'),
                value: _allowReview,
                contentPadding: EdgeInsets.zero,
                onChanged: (val) => setState(() => _allowReview = val),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(widget.existingQuiz == null ? 'Create' : 'Save'),
        ),
      ],
    );
  }
}
