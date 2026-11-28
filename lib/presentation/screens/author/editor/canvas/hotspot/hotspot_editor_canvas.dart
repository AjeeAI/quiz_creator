import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/core/utils/uuid_generator.dart';
import 'package:quiz_creator/data/isar/collections/media_asset_collection.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/presentation/providers/app_providers.dart';

/// Editor canvas for Hotspot (Click-map) questions.
/// Allows uploading an image and defining rectangular clickable zones
/// stored as fractional coordinates (0.0 to 1.0) for resolution independence.
class HotspotEditorCanvas extends ConsumerStatefulWidget {
  const HotspotEditorCanvas({
    super.key,
    required this.quizUuid,
    required this.question,
    required this.onChanged,
  });

  final String quizUuid;
  final QuestionEmbedded question;
  final VoidCallback onChanged;

  @override
  ConsumerState<HotspotEditorCanvas> createState() => _HotspotEditorCanvasState();
}

class _HotspotEditorCanvasState extends ConsumerState<HotspotEditorCanvas> {
  MediaAssetCollection? _imageAsset;
  bool _loadingImage = false;

  Offset? _dragStart;
  Offset? _dragCurrent;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  @override
  void didUpdateWidget(covariant HotspotEditorCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.question.bodyMediaUuid != widget.question.bodyMediaUuid) {
      _loadImage();
    }
  }

  Future<void> _loadImage() async {
    final mediaUuid = widget.question.bodyMediaUuid;
    if (mediaUuid == null) {
      setState(() => _imageAsset = null);
      return;
    }

    setState(() => _loadingImage = true);
    final mediaRepo = ref.read(mediaRepositoryProvider);
    final assetsResult = await mediaRepo.getAssetsForQuiz(widget.quizUuid);
    final assets = assetsResult.getOrElse((_) => []);
    final found = assets.cast<MediaAssetCollection?>().firstWhere(
          (a) => a?.uuid == mediaUuid,
          orElse: () => null,
        );

    if (mounted) {
      setState(() {
        _imageAsset = found;
        _loadingImage = false;
      });
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source);
    if (picked != null) {
      final mediaService = ref.read(mediaServiceProvider);
      final result = await mediaService.ingestMedia(
        sourcePath: picked.path,
        quizUuid: widget.quizUuid,
        mimeType: 'image/jpeg',
      );

      result.fold(
        (failure) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to load image: ${failure.message}')),
            );
          }
        },
        (asset) {
          widget.question.bodyMediaUuid = asset.uuid;
          widget.onChanged();
          _loadImage();
        },
      );
    }
  }

  void _onPanStart(DragStartDetails details, BoxConstraints constraints) {
    setState(() {
      _dragStart = details.localPosition;
      _dragCurrent = details.localPosition;
    });
  }

  void _onPanUpdate(DragUpdateDetails details, BoxConstraints constraints) {
    setState(() {
      _dragCurrent = details.localPosition;
    });
  }

  void _onPanEnd(DragEndDetails details, BoxConstraints constraints) {
    if (_dragStart != null && _dragCurrent != null) {
      final x1 = _dragStart!.dx;
      final y1 = _dragStart!.dy;
      final x2 = _dragCurrent!.dx;
      final y2 = _dragCurrent!.dy;

      final left = (x1 < x2 ? x1 : x2) / constraints.maxWidth;
      final top = (y1 < y2 ? y1 : y2) / constraints.maxHeight;
      final width = (x1 - x2).abs() / constraints.maxWidth;
      final height = (y1 - y2).abs() / constraints.maxHeight;

      // Minimum size threshold (at least 5% width/height)
      if (width >= 0.05 && height >= 0.05) {
        final zone = HotspotZoneEmbedded.create(
          uuid: UuidGenerator.generate(),
          label: 'Zone ${widget.question.hotspotZones.length + 1}',
          xPercent: left.clamp(0.0, 1.0),
          yPercent: top.clamp(0.0, 1.0),
          widthPercent: width.clamp(0.05, 1.0),
          heightPercent: height.clamp(0.05, 1.0),
          isCorrect: widget.question.hotspotZones.isEmpty, // Default first is correct
        );
        widget.question.hotspotZones.add(zone);
        widget.onChanged();
      }
    }

    setState(() {
      _dragStart = null;
      _dragCurrent = null;
    });
  }

  void _removeZone(int index) {
    widget.question.hotspotZones.removeAt(index);
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hotspot Image & Clickable Target Zones',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.space4),
        Text(
          'Upload an image and drag across it to define target hit zones. Specify which zones are correct answers.',
          style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.outline),
        ),
        const SizedBox(height: AppSpacing.space12),

        // Image area or picker button
        if (_loadingImage)
          const Center(child: CircularProgressIndicator())
        else if (_imageAsset != null && File(_imageAsset!.localPath).existsSync())
          Column(
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: colorScheme.outline),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: GestureDetector(
                      onPanStart: (d) => _onPanStart(d, constraints),
                      onPanUpdate: (d) => _onPanUpdate(d, constraints),
                      onPanEnd: (d) => _onPanEnd(d, constraints),
                      child: Stack(
                        children: [
                          Image.file(
                            File(_imageAsset!.localPath),
                            width: constraints.maxWidth,
                            fit: BoxFit.contain,
                          ),
                          // Existing zones overlay
                          ...widget.question.hotspotZones.map((zone) {
                            return Positioned(
                              left: zone.xPercent * constraints.maxWidth,
                              top: zone.yPercent * 250, // estimated preview height
                              width: zone.widthPercent * constraints.maxWidth,
                              height: zone.heightPercent * 250,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: zone.isCorrect
                                      ? colorScheme.secondary.withValues(alpha: 0.3)
                                      : colorScheme.error.withValues(alpha: 0.3),
                                  border: Border.all(
                                    color: zone.isCorrect
                                        ? colorScheme.secondary
                                        : colorScheme.error,
                                    width: 2,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    zone.label,
                                    style: TextStyle(
                                      color: zone.isCorrect
                                          ? colorScheme.secondary
                                          : colorScheme.error,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.space8),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text('Change Image'),
                  ),
                ],
              ),
            ],
          )
        else
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: colorScheme.outlineVariant,
                style: BorderStyle.solid,
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_photo_alternate_outlined,
                    size: 48,
                    color: colorScheme.outline,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'No image attached',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.outline,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FilledButton.tonalIcon(
                        onPressed: () => _pickImage(ImageSource.gallery),
                        icon: const Icon(Icons.photo_library),
                        label: const Text('Gallery'),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.tonalIcon(
                        onPressed: () => _pickImage(ImageSource.camera),
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('Camera'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

        const SizedBox(height: AppSpacing.space16),

        // Zones list
        if (widget.question.hotspotZones.isNotEmpty) ...[
          Text(
            'Defined Hit Zones',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSpacing.space8),
          ...List.generate(widget.question.hotspotZones.length, (index) {
            final zone = widget.question.hotspotZones[index];
            return Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.space8),
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.space12,
                vertical: AppSpacing.space4,
              ),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: colorScheme.outlineVariant),
              ),
              child: Row(
                children: [
                  Checkbox(
                    value: zone.isCorrect,
                    onChanged: (val) {
                      zone.isCorrect = val ?? false;
                      widget.onChanged();
                    },
                  ),
                  Expanded(
                    child: TextFormField(
                      initialValue: zone.label,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Zone label',
                      ),
                      onChanged: (val) {
                        zone.label = val;
                        widget.onChanged();
                      },
                    ),
                  ),
                  Text(
                    zone.isCorrect ? 'Correct Target' : 'Distractor',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: zone.isCorrect
                          ? colorScheme.secondary
                          : colorScheme.outline,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.delete_outline,
                      color: colorScheme.error,
                      size: 20,
                    ),
                    onPressed: () => _removeZone(index),
                  ),
                ],
              ),
            );
          }),
        ],
      ],
    );
  }
}
