import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/presentation/providers/app_providers.dart';

/// Row allowing authors to attach photos (camera/gallery), audio prompts, or local files.
/// Guarantees that only absolute local file paths are ingested into the app sandbox.
class MediaAttachmentRow extends ConsumerWidget {
  const MediaAttachmentRow({
    super.key,
    required this.quizUuid,
    required this.mediaUuid,
    required this.onMediaChanged,
  });

  final String quizUuid;
  final String? mediaUuid;
  final ValueChanged<String?> onMediaChanged;

  Future<void> _pickImage(
    BuildContext context,
    WidgetRef ref,
    ImageSource source,
  ) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source);
    if (picked != null) {
      final mediaService = ref.read(mediaServiceProvider);
      final result = await mediaService.ingestMedia(
        sourcePath: picked.path,
        quizUuid: quizUuid,
        mimeType: 'image/jpeg',
      );
      result.fold(
        (failure) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to attach image: ${failure.message}')),
            );
          }
        },
        (asset) => onMediaChanged(asset.uuid),
      );
    }
  }

  Future<void> _pickFile(BuildContext context, WidgetRef ref) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['jpg', 'png', 'mp3', 'm4a', 'wav'],
    );
    if (result != null && result.files.single.path != null) {
      final path = result.files.single.path!;
      final ext = path.split('.').last.toLowerCase();
      final mime = (ext == 'mp3' || ext == 'm4a' || ext == 'wav')
          ? 'audio/mpeg'
          : 'image/jpeg';

      final mediaService = ref.read(mediaServiceProvider);
      final ingestResult = await mediaService.ingestMedia(
        sourcePath: path,
        quizUuid: quizUuid,
        mimeType: mime,
      );
      ingestResult.fold(
        (failure) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to attach media: ${failure.message}')),
            );
          }
        },
        (asset) => onMediaChanged(asset.uuid),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.space12,
        vertical: AppSpacing.space8,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(
            Icons.attachment_outlined,
            size: 20,
            color: colorScheme.outline,
          ),
          const SizedBox(width: AppSpacing.space8),
          Expanded(
            child: Text(
              mediaUuid == null
                  ? 'Attach photo or audio prompt'
                  : 'Media attached (UUID: ${mediaUuid!.substring(0, 8)}...)',
              style: theme.textTheme.bodySmall?.copyWith(
                color: mediaUuid == null
                    ? colorScheme.outline
                    : colorScheme.primary,
                fontWeight:
                    mediaUuid == null ? FontWeight.normal : FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (mediaUuid != null)
            IconButton(
              icon: const Icon(Icons.clear, size: 20),
              tooltip: 'Remove attachment',
              onPressed: () => onMediaChanged(null),
            )
          else ...[
            IconButton(
              icon: const Icon(Icons.photo_camera_outlined, size: 20),
              tooltip: 'Take Photo',
              onPressed: () => _pickImage(context, ref, ImageSource.camera),
            ),
            IconButton(
              icon: const Icon(Icons.photo_library_outlined, size: 20),
              tooltip: 'Gallery Image',
              onPressed: () => _pickImage(context, ref, ImageSource.gallery),
            ),
            IconButton(
              icon: const Icon(Icons.folder_open_outlined, size: 20),
              tooltip: 'Pick File',
              onPressed: () => _pickFile(context, ref),
            ),
          ],
        ],
      ),
    );
  }
}
