import 'package:flutter/material.dart';
import '../../../../../common/widgets/forms/form_styles.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shaoni/core/constants/asset_resources.dart';
import 'package:shaoni/common/widgets/sized_boxes/sizer.dart';
import 'package:shaoni/core/constants/app_sizes.dart';
import 'package:shaoni/core/constants/colors.dart';
import 'package:shaoni/generated/l10n.dart';
import 'dart:io';
import 'dart:convert';

class FileUploadWidget extends StatefulWidget {
  /// Callback to return the file name and base64 string to the parent.
  /// Returns null when the user removes the file.
  final void Function(String? fileName, String? base64String)? onPickedFile;
  final String? title;

  const FileUploadWidget({super.key, this.onPickedFile, this.title});

  @override
  State<FileUploadWidget> createState() => _FileUploadWidgetState();
}

class _FileUploadWidgetState extends State<FileUploadWidget> {
  PlatformFile? _pickedFile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Upload section title
        if (widget.title != '')
          Text(
            widget.title ?? S.current.attachments,
            style: DFormStyles.label(context),
          ),
        if (widget.title != '') const Sizer(height: 8),

        /// Upload box
        GestureDetector(
          onTap: () async {
            try {
              final result = await FilePicker.platform.pickFiles(
                type: FileType.any,
              );

              if (result != null && result.files.single.path != null) {
                try {
                  final file = File(result.files.single.path!);
                  final fileBytes = await file.readAsBytes();
                  final base64String = base64Encode(fileBytes);

                  if (!mounted) return;

                  setState(() {
                    _pickedFile = result.files.single;
                  });

                  if (widget.onPickedFile != null) {
                    widget.onPickedFile!(_pickedFile!.name, base64String);
                  }
                } catch (_) {
                  if (!mounted) return;
                }
              }
            } catch (e) {
              if (!mounted) return;
            }
          },

          /// "+ إرفاق ملف" row (new design)
          child: Container(
            width: double.infinity,
            height: AppSizes.actionButtonHeight * 0.95,
            padding: EdgeInsets.symmetric(horizontal: AppSizes.padding),
            decoration: BoxDecoration(
              border: Border.all(color: ColorRes.borderLight),
              borderRadius: BorderRadius.circular(AppSizes.borderRadiusIcon),
              color: ColorRes.surfaceLight,
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  AssetRes.formAttachPlusIcon,
                  width: AppSizes.iconSm,
                  height: AppSizes.iconSm,
                  colorFilter: const ColorFilter.mode(
                    ColorRes.primary,
                    BlendMode.srcIn,
                  ),
                ),
                const Sizer(width: 8),
                Text(
                  S.current.formAttachFile,
                  style: DFormStyles.hint(context)?.copyWith(
                    fontSize: AppSizes.iconXs * 0.83,
                  ),
                ),
              ],
            ),
          ),
        ),

        /// Display selected file
        if (_pickedFile != null) ...[
          const Sizer(height: 10),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSizes.padding,
              vertical: AppSizes.padding * 0.6,
            ),
            decoration: BoxDecoration(
              border: Border.all(color: ColorRes.borderLight),
              borderRadius: BorderRadius.circular(AppSizes.borderRadiusIcon),
              color: ColorRes.surfaceLight,
            ),
            child: Row(
              children: [
                Icon(
                  _getFileIcon(_pickedFile!.extension ?? ''),
                  color: ColorRes.primary,
                  size: AppSizes.iconMd,
                ),
                const Sizer(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _pickedFile!.name,
                        style: DFormStyles.value(context),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        _formatFileSize(_pickedFile!.size),
                        style: DFormStyles.hint(context)?.copyWith(
                          fontSize: AppSizes.fontSizeTiny,
                        ),
                      ),
                    ],
                  ),
                ),

                /// Remove button
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _pickedFile = null;
                    });

                    /// NOTIFY PARENT THAT FILE WAS REMOVED
                    if (widget.onPickedFile != null) {
                      widget.onPickedFile!(null, null);
                    }
                  },
                  child: Icon(
                    Icons.close,
                    size: AppSizes.iconSm * 1.1,
                    color: ColorRes.textHint,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  IconData _getFileIcon(String extension) {
    switch (extension.toLowerCase()) {
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'doc':
      case 'docx':
        return Icons.description;
      case 'jpg':
      case 'jpeg':
      case 'png':
        return Icons.image;
      case 'xlsx':
      case 'xls':
        return Icons.table_chart;
      default:
        return Icons.attach_file;
    }
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(2)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }
}
