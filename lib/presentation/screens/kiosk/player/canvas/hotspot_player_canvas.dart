import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/presentation/providers/app_providers.dart';

/// Player canvas for Hotspot (Click-Map) questions.
/// Students tap on the image to place a marker at that location.
class HotspotPlayerCanvas extends ConsumerStatefulWidget {
  const HotspotPlayerCanvas({
    super.key,
    required this.question,
    required this.answer,
    required this.onAnswerChanged,
  });

  final QuestionEmbedded question;
  final StudentAnswerEmbedded answer;
  final ValueChanged<StudentAnswerEmbedded> onAnswerChanged;

  @override
  ConsumerState<HotspotPlayerCanvas> createState() =>
      _HotspotPlayerCanvasState();
}

class _HotspotPlayerCanvasState extends ConsumerState<HotspotPlayerCanvas> {
  final GlobalKey _imageKey = GlobalKey();

  void _onImageTapped(TapUpDetails details) {
    final renderBox =
        _imageKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final localPos = renderBox.globalToLocal(details.globalPosition);
    final width = renderBox.size.width;
    final height = renderBox.size.height;

    if (width <= 0 || height <= 0) return;

    final tapXPercent = (localPos.dx / width).clamp(0.0, 1.0);
    final tapYPercent = (localPos.dy / height).clamp(0.0, 1.0);

    final updated = StudentAnswerEmbedded.empty(widget.question.uuid)
      ..tapXPercent = tapXPercent
      ..tapYPercent = tapYPercent
      ..selectedOptionUuids = widget.answer.selectedOptionUuids
      ..matchedPairJson = widget.answer.matchedPairJson
      ..orderedItemUuids = widget.answer.orderedItemUuids
      ..answeredAt = DateTime.now().millisecondsSinceEpoch;

    widget.onAnswerChanged(updated);
  }

  void _clearPin() {
    final updated = StudentAnswerEmbedded.empty(widget.question.uuid)
      ..tapXPercent = null
      ..tapYPercent = null
      ..selectedOptionUuids = widget.answer.selectedOptionUuids
      ..matchedPairJson = widget.answer.matchedPairJson
      ..orderedItemUuids = widget.answer.orderedItemUuids
      ..answeredAt = DateTime.now().millisecondsSinceEpoch;

    widget.onAnswerChanged(updated);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final mediaUuid = widget.question.bodyMediaUuid;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.touch_app, size: 18, color: colorScheme.primary),
                const SizedBox(width: AppSpacing.space8),
                Text(
                  widget.answer.tapXPercent != null
                      ? 'Tap image again to move pin'
                      : 'Tap on the image to place your answer pin',
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
            if (widget.answer.tapXPercent != null)
              TextButton.icon(
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                ),
                onPressed: _clearPin,
                icon: const Icon(Icons.clear, size: 16),
                label: const Text('Clear Pin'),
              ),
          ],
        ),

        const SizedBox(height: AppSpacing.space8),

        if (mediaUuid == null)
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text('No image attached to this hotspot question.'),
            ),
          )
        else
          FutureBuilder(
            future: ref.read(mediaRepositoryProvider).getByUuid(mediaUuid),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.space24),
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              final asset = snapshot.data?.fold((_) => null, (a) => a);
              if (asset == null || !File(asset.localPath).existsSync()) {
                return Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text('Image file not found on device storage.'),
                  ),
                );
              }

              final hasPin = widget.answer.tapXPercent != null &&
                  widget.answer.tapYPercent != null;

              return ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: GestureDetector(
                  onTapUp: _onImageTapped,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Stack(
                        key: _imageKey,
                        alignment: Alignment.topLeft,
                        children: [
                          Image.file(
                            File(asset.localPath),
                            width: constraints.maxWidth,
                            fit: BoxFit.contain,
                          ),

                          // Pin Marker
                          if (hasPin)
                            Positioned(
                              left: (widget.answer.tapXPercent! *
                                      constraints.maxWidth) -
                                  18,
                              top: (widget.answer.tapYPercent! *
                                      (constraints.maxWidth * 0.75)) -
                                  36, // Offset to point the pin tip
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.red.shade700,
                                      borderRadius: BorderRadius.circular(4),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Colors.black26,
                                          blurRadius: 4,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: const Text(
                                      'Your Pin',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.location_on,
                                    size: 32,
                                    color: Colors.red.shade700,
                                    shadows: const [
                                      Shadow(
                                        color: Colors.black38,
                                        blurRadius: 4,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
