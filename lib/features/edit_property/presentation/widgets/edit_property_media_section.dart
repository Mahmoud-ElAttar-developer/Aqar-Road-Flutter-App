import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_server_image.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_media_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_media_state.dart';

class EditPropertyMediaSection extends StatelessWidget {
  const EditPropertyMediaSection({
    super.key,
    required this.videoLinkController,
  });

  final TextEditingController videoLinkController;

  @override
  Widget build(BuildContext context) {
    final propertyCubit = context.read<EditPropertyCubit>();

    return BlocBuilder<EditPropertyMediaCubit, EditPropertyMediaState>(
      builder: (context, state) {
        final mediaCubit = context.read<EditPropertyMediaCubit>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'الصور المحددة: ${state.selectedImageCount} / ${EditPropertyMediaState.maximumImageCount}',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            SizedBox(height: AppSpacing.v4),
            Text(
              'محفوظة: ${state.selectedServerImages.length}  •  جديدة من الجهاز: ${state.localImages.length}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (state.validationErrorMessage != null) ...[
              SizedBox(height: AppSpacing.v4),
              _MediaMessage(
                message: state.validationErrorMessage!,
                color: AppColors.redColor,
              ),
            ],
            SizedBox(height: AppSpacing.v16),
            const _SectionLabel(label: 'الصور المحفوظة على الخادم'),
            SizedBox(height: AppSpacing.v8),
            if (state.serverImages.isEmpty)
              const _MediaMessage(
                message: 'لا تتوفر بيانات صور محفوظة للعرض',
                color: AppColors.colorTextSecondary,
              ),
            if (state.selectedServerImages.isNotEmpty)
              _ImageWrap(
                children: [
                  for (final image in state.selectedServerImages)
                    _ServerImageTile(
                      key: ValueKey('server-${image.id}'),
                      image: image,
                      markedForRemoval: false,
                      onPressed: () =>
                          mediaCubit.toggleServerImageRemoval(image.id),
                    ),
                ],
              ),
            if (state.removedServerImages.isNotEmpty) ...[
              SizedBox(height: AppSpacing.v12),
              const _MediaMessage(
                message: 'محددة للإزالة محليًا فقط، ولم تُحذف من الخادم',
                color: AppColors.redColor,
              ),
              SizedBox(height: AppSpacing.v8),
              _ImageWrap(
                children: [
                  for (final image in state.removedServerImages)
                    _ServerImageTile(
                      key: ValueKey('removed-${image.id}'),
                      image: image,
                      markedForRemoval: true,
                      onPressed: () =>
                          mediaCubit.toggleServerImageRemoval(image.id),
                    ),
                ],
              ),
            ],
            SizedBox(height: AppSpacing.v16),
            const _SectionLabel(label: 'صور جديدة من الجهاز'),
            SizedBox(height: AppSpacing.v8),
            if (state.localImages.isEmpty)
              const _MediaMessage(
                message: 'لم يتم اختيار صور جديدة',
                color: AppColors.colorTextSecondary,
              )
            else
              _ImageWrap(
                children: [
                  for (final image in state.localImages)
                    _LocalImageTile(
                      key: ValueKey('local-${image.path}'),
                      file: image,
                      onRemove: () => mediaCubit.removeLocalImage(image.path),
                    ),
                ],
              ),
            SizedBox(height: AppSpacing.v12),
            OutlinedButton.icon(
              onPressed: state.isPickingImages ? null : mediaCubit.pickImages,
              icon: state.isPickingImages
                  ? SizedBox(
                      width: 18.r,
                      height: 18.r,
                      child: const CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.add_photo_alternate_outlined),
              label: Text(
                state.isPickingImages
                    ? 'جارٍ اختيار الصور'
                    : 'إضافة صور من الجهاز',
              ),
            ),
            if (state.selectionErrorMessage != null) ...[
              SizedBox(height: AppSpacing.v4),
              _MediaMessage(
                message: state.selectionErrorMessage!,
                color: AppColors.redColor,
              ),
            ],
            SizedBox(height: AppSpacing.v16),
            CustomTextField(
              controller: videoLinkController,
              label: 'رابط الفيديو',
              hint: 'أدخل رابط الفيديو',
              fillColor: AppColors.lightGoldHover,
              onChanged: propertyCubit.updateVideoLink,
            ),
          ],
        );
      },
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) =>
      Text(label, style: Theme.of(context).textTheme.titleSmall);
}

class _MediaMessage extends StatelessWidget {
  const _MediaMessage({required this.message, required this.color});

  final String message;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      message,
      style: TextStyle(color: color, fontSize: 12.sp),
    );
  }
}

class _ImageWrap extends StatelessWidget {
  const _ImageWrap({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.s8,
      runSpacing: AppSpacing.v8,
      children: children,
    );
  }
}

class _ServerImageTile extends StatelessWidget {
  const _ServerImageTile({
    super.key,
    required this.image,
    required this.markedForRemoval,
    required this.onPressed,
  });

  final EditPropertyServerImage image;
  final bool markedForRemoval;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return _ImageTile(
      markedForRemoval: markedForRemoval,
      onPressed: onPressed,
      actionTooltip: markedForRemoval
          ? 'استعادة الصورة'
          : 'تحديد الصورة للإزالة',
      badge: markedForRemoval ? 'محددة للإزالة' : 'محفوظة',
      image: CachedNetworkImage(
        imageUrl: image.url,
        width: 106.w,
        height: 86.h,
        fit: BoxFit.cover,
        errorWidget: (_, _, _) => const _BrokenImage(),
      ),
    );
  }
}

class _LocalImageTile extends StatelessWidget {
  const _LocalImageTile({
    super.key,
    required this.file,
    required this.onRemove,
  });

  final XFile file;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return _ImageTile(
      onPressed: onRemove,
      actionTooltip: 'إزالة الصورة الجديدة',
      badge: 'جديدة',
      image: Image.file(
        File(file.path),
        width: 106.w,
        height: 86.h,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const _BrokenImage(),
      ),
    );
  }
}

class _ImageTile extends StatelessWidget {
  const _ImageTile({
    required this.image,
    required this.badge,
    required this.actionTooltip,
    required this.onPressed,
    this.markedForRemoval = false,
  });

  final Widget image;
  final String badge;
  final String actionTooltip;
  final VoidCallback onPressed;
  final bool markedForRemoval;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 106.w,
      height: 110.h,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: SizedBox(width: 106.w, height: 86.h, child: image),
          ),
          if (markedForRemoval)
            Positioned.fill(
              bottom: 24.h,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.darkerBlue.withValues(alpha: 0.52),
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            ),
          PositionedDirectional(
            top: 4.h,
            end: 4.w,
            child: IconButton(
              tooltip: actionTooltip,
              visualDensity: VisualDensity.compact,
              constraints: BoxConstraints.tightFor(width: 28.r, height: 28.r),
              padding: EdgeInsets.zero,
              onPressed: onPressed,
              style: IconButton.styleFrom(
                backgroundColor: AppColors.darkerBlue.withValues(alpha: 0.75),
                foregroundColor: Colors.white,
              ),
              icon: Icon(
                markedForRemoval ? Icons.undo : Icons.close,
                size: 16.r,
              ),
            ),
          ),
          PositionedDirectional(
            bottom: 0,
            start: 0,
            end: 0,
            child: Text(
              badge,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: markedForRemoval
                    ? AppColors.redColor
                    : AppColors.normalBlue,
                fontSize: 10.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrokenImage extends StatelessWidget {
  const _BrokenImage();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 106.w,
      height: 86.h,
      color: AppColors.lightGrey,
      alignment: Alignment.center,
      child: const Icon(
        Icons.broken_image_outlined,
        color: AppColors.colorTextSecondary,
      ),
    );
  }
}
