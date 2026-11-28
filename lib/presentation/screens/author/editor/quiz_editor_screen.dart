import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/core/constants/layout_breakpoints.dart';
import 'package:quiz_creator/core/utils/uuid_generator.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/presentation/providers/app_providers.dart';
import 'package:quiz_creator/presentation/widgets/media_attachment_row.dart';
import 'package:quiz_creator/presentation/widgets/save_indicator.dart';
import 'canvas/hotspot/hotspot_editor_canvas.dart';
import 'canvas/matching/matching_editor_canvas.dart';
import 'canvas/mcq/mcq_editor_canvas.dart';
import 'canvas/sequence/sequence_editor_canvas.dart';
import 'widgets/question_list_item.dart';

/// Full Question Editor Screen:
/// - Responsive adaptive layout:
///   - Compact (< 600 dp / phone / Redmi 15C): Full-screen editor with bottom-bar question navigator & modal list
///   - Medium/Expanded (>= 600 dp / tablet / desktop): Split-pane master-detail (question sidebar + canvas)
/// - Common header (type switcher, body text, points stepper, media attachment)
/// - Type-specific editor canvases (MCQ, Matching, Hotspot, Sequence)
/// - 2-second debounced autosave with real-time save indicator
class QuizEditorScreen extends ConsumerStatefulWidget {
  const QuizEditorScreen({super.key, required this.quizUuid});

  final String quizUuid;

  @override
  ConsumerState<QuizEditorScreen> createState() => _QuizEditorScreenState();
}

class _QuizEditorScreenState extends ConsumerState<QuizEditorScreen> {
  QuizCollection? _quiz;
  int _selectedIndex = 0;
  bool _loading = true;

  final _bodyTextController = TextEditingController();
  final _feedbackCorrectController = TextEditingController();
  final _feedbackIncorrectController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadQuiz();
  }

  @override
  void dispose() {
    _bodyTextController.dispose();
    _feedbackCorrectController.dispose();
    _feedbackIncorrectController.dispose();
    super.dispose();
  }

  Future<void> _loadQuiz() async {
    final quizRepo = ref.read(quizRepositoryProvider);
    final result = await quizRepo.getByUuid(widget.quizUuid);
    result.fold(
      (failure) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to load quiz: ${failure.message}')),
          );
        }
      },
      (quiz) {
        if (mounted) {
          setState(() {
            _quiz = quiz;
            _loading = false;
            // Ensure at least one question exists
            if (_quiz != null && _quiz!.questions.isEmpty) {
              _addNewQuestion('mcq');
            } else {
              _syncControllersToActiveQuestion();
            }
          });
        }
      },
    );
  }

  QuestionEmbedded? get _activeQuestion {
    if (_quiz == null || _quiz!.questions.isEmpty) return null;
    if (_selectedIndex >= _quiz!.questions.length) {
      _selectedIndex = _quiz!.questions.length - 1;
    }
    return _quiz!.questions[_selectedIndex];
  }

  void _syncControllersToActiveQuestion() {
    final q = _activeQuestion;
    if (q != null) {
      _bodyTextController.text = q.bodyText;
      _feedbackCorrectController.text = q.feedbackCorrect ?? '';
      _feedbackIncorrectController.text = q.feedbackIncorrect ?? '';
    }
  }

  void _triggerAutosave() {
    if (_quiz != null) {
      ref.read(autosaveProvider.notifier).onContentChanged(_quiz!);
    }
  }

  void _addNewQuestion(String type) {
    if (_quiz == null) return;
    final nextIndex = _quiz!.questions.length;
    final q = QuestionEmbedded.blank(
      uuid: UuidGenerator.generate(),
      orderIndex: nextIndex,
      type: type,
    );
    _quiz!.questions.add(q);
    setState(() {
      _selectedIndex = nextIndex;
      _syncControllersToActiveQuestion();
    });
    _triggerAutosave();
  }

  void _deleteQuestion(int index) {
    if (_quiz == null || _quiz!.questions.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('A quiz must have at least one question.')),
      );
      return;
    }

    setState(() {
      _quiz!.questions.removeAt(index);
      for (int i = 0; i < _quiz!.questions.length; i++) {
        _quiz!.questions[i].orderIndex = i;
      }
      if (_selectedIndex >= _quiz!.questions.length) {
        _selectedIndex = _quiz!.questions.length - 1;
      }
      _syncControllersToActiveQuestion();
    });
    _triggerAutosave();
  }

  void _switchQuestionType(String newType) {
    final q = _activeQuestion;
    if (q == null || q.type == newType) return;
    setState(() {
      q.type = newType;
    });
    _triggerAutosave();
  }

  void _showAddQuestionDialog() {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.space16),
                child: Text(
                  'Select Question Type',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.radio_button_checked, color: Color(0xFF1565C0)),
                title: const Text('Multiple Choice (MCQ)'),
                onTap: () {
                  Navigator.of(context).pop();
                  _addNewQuestion('mcq');
                },
              ),
              ListTile(
                leading: const Icon(Icons.compare_arrows, color: Color(0xFF6A1B9A)),
                title: const Text('Drag-and-Drop Matching'),
                onTap: () {
                  Navigator.of(context).pop();
                  _addNewQuestion('matching');
                },
              ),
              ListTile(
                leading: const Icon(Icons.touch_app, color: Color(0xFF00695C)),
                title: const Text('Hotspot (Click Map)'),
                onTap: () {
                  Navigator.of(context).pop();
                  _addNewQuestion('hotspot');
                },
              ),
              ListTile(
                leading: const Icon(Icons.sort, color: Color(0xFFE65100)),
                title: const Text('Sequencing'),
                onTap: () {
                  Navigator.of(context).pop();
                  _addNewQuestion('sequence');
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showQuestionsSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.6,
          maxChildSize: 0.9,
          builder: (context, scrollController) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.space16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Questions (${_quiz?.questions.length ?? 0})',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add),
                        tooltip: 'Add Question',
                        onPressed: () {
                          Navigator.of(context).pop();
                          _showAddQuestionDialog();
                        },
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.all(AppSpacing.space16),
                    itemCount: _quiz?.questions.length ?? 0,
                    itemBuilder: (context, i) {
                      final q = _quiz!.questions[i];
                      return QuestionListItem(
                        question: q,
                        index: i,
                        isSelected: i == _selectedIndex,
                        onTap: () {
                          setState(() {
                            _selectedIndex = i;
                            _syncControllersToActiveQuestion();
                          });
                          Navigator.of(context).pop();
                        },
                        onDelete: () {
                          _deleteQuestion(i);
                          Navigator.of(context).pop();
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildEditorCanvas() {
    final q = _activeQuestion;
    if (q == null) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.space16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header: Type selector & points ────────────────────────────────
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  isExpanded: true,
                  initialValue: q.type,
                  decoration: const InputDecoration(
                    labelText: 'Question Type',
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'mcq', child: Text('Multiple Choice')),
                    DropdownMenuItem(value: 'matching', child: Text('Matching Pairs')),
                    DropdownMenuItem(value: 'hotspot', child: Text('Hotspot (Click Map)')),
                    DropdownMenuItem(value: 'sequence', child: Text('Sequencing')),
                  ],
                  onChanged: (val) {
                    if (val != null) _switchQuestionType(val);
                  },
                ),
              ),
              const SizedBox(width: AppSpacing.space12),
              // Points Stepper
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: colorScheme.outlineVariant),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove, size: 16),
                      onPressed: q.points > 1
                          ? () {
                              setState(() => q.points--);
                              _triggerAutosave();
                            }
                          : null,
                    ),
                    Text(
                      '${q.points} pt${q.points > 1 ? 's' : ''}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add, size: 16),
                      onPressed: () {
                        setState(() => q.points++);
                        _triggerAutosave();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.space16),

          // ── Question Body Text ───────────────────────────────────────────
          TextFormField(
            controller: _bodyTextController,
            decoration: const InputDecoration(
              labelText: 'Question Prompt / Instruction *',
              hintText: 'Enter question text or instructions here...',
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
            maxLines: 3,
            onChanged: (text) {
              q.bodyText = text;
              _triggerAutosave();
            },
          ),
          const SizedBox(height: AppSpacing.space12),

          // ── Media Attachment Row ─────────────────────────────────────────
          MediaAttachmentRow(
            quizUuid: widget.quizUuid,
            mediaUuid: q.bodyMediaUuid,
            onMediaChanged: (newMediaUuid) {
              setState(() => q.bodyMediaUuid = newMediaUuid);
              _triggerAutosave();
            },
          ),
          const SizedBox(height: AppSpacing.space24),

          // ── Type-Specific Canvas ─────────────────────────────────────────
          switch (q.type) {
            'mcq' => McqEditorCanvas(
                question: q,
                onChanged: _triggerAutosave,
              ),
            'matching' => MatchingEditorCanvas(
                question: q,
                onChanged: _triggerAutosave,
              ),
            'hotspot' => HotspotEditorCanvas(
                quizUuid: widget.quizUuid,
                question: q,
                onChanged: _triggerAutosave,
              ),
            'sequence' => SequenceEditorCanvas(
                question: q,
                onChanged: _triggerAutosave,
              ),
            _ => const Text('Unknown question type'),
          },

          const SizedBox(height: AppSpacing.space24),
          const Divider(),

          // ── Optional Feedback Section ─────────────────────────────────────
          ExpansionTile(
            title: Text(
              'Answer Feedback (Optional)',
              style: theme.textTheme.titleSmall,
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.space8),
                child: TextFormField(
                  controller: _feedbackCorrectController,
                  decoration: const InputDecoration(
                    labelText: 'Correct Answer Feedback',
                    hintText: 'e.g. Well done! That is correct.',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (text) {
                    q.feedbackCorrect = text.trim().isEmpty ? null : text.trim();
                    _triggerAutosave();
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.space8),
                child: TextFormField(
                  controller: _feedbackIncorrectController,
                  decoration: const InputDecoration(
                    labelText: 'Incorrect Answer Feedback',
                    hintText: 'e.g. Remember to check the textbook chapter 3.',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (text) {
                    q.feedbackIncorrect = text.trim().isEmpty ? null : text.trim();
                    _triggerAutosave();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final autosaveState = ref.watch(autosaveProvider);
    final width = MediaQuery.sizeOf(context).width;
    final isCompact = width < Breakpoints.medium;

    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_quiz == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Quiz not found')),
      );
    }

    final totalQuestions = _quiz!.questions.length;
    final currentQNumber = _selectedIndex + 1;

    // ── Phone Layout (< 600 dp / Redmi 15C) ────────────────────────────────
    if (isCompact) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/author/library'),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _quiz!.title,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                'Question $currentQNumber of $totalQuestions',
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: SaveIndicator(autosaveState: autosaveState),
            ),
          ],
        ),
        body: _buildEditorCanvas(),
        bottomNavigationBar: BottomAppBar(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.list_alt),
                tooltip: 'View all questions',
                onPressed: _showQuestionsSheet,
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, size: 16),
                    tooltip: 'Previous question',
                    onPressed: _selectedIndex > 0
                        ? () {
                            setState(() {
                              _selectedIndex--;
                              _syncControllersToActiveQuestion();
                            });
                          }
                        : null,
                  ),
                  Text('$currentQNumber / $totalQuestions'),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward_ios, size: 16),
                    tooltip: 'Next question',
                    onPressed: _selectedIndex < totalQuestions - 1
                        ? () {
                            setState(() {
                              _selectedIndex++;
                              _syncControllersToActiveQuestion();
                            });
                          }
                        : null,
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.add_circle, color: Color(0xFF1A6BC4)),
                tooltip: 'Add new question',
                onPressed: _showAddQuestionDialog,
              ),
            ],
          ),
        ),
      );
    }

    // ── Tablet / Desktop Split-Pane Layout (>= 600 dp) ─────────────────────
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/author/library'),
        ),
        title: Text('${_quiz!.title} — Editor'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: SaveIndicator(autosaveState: autosaveState),
          ),
        ],
      ),
      body: Row(
        children: [
          // Left Sidebar: Question List Panel (fixed 280 dp)
          Container(
            width: 280,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerLow,
              border: Border(
                right: BorderSide(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.space16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Questions ($totalQuestions)',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add, size: 20),
                        tooltip: 'Add Question',
                        onPressed: _showAddQuestionDialog,
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppSpacing.space8),
                    itemCount: totalQuestions,
                    itemBuilder: (context, i) {
                      final q = _quiz!.questions[i];
                      return QuestionListItem(
                        question: q,
                        index: i,
                        isSelected: i == _selectedIndex,
                        onTap: () {
                          setState(() {
                            _selectedIndex = i;
                            _syncControllersToActiveQuestion();
                          });
                        },
                        onDelete: () => _deleteQuestion(i),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Right Main: Editor Canvas
          Expanded(
            child: _buildEditorCanvas(),
          ),
        ],
      ),
    );
  }
}
