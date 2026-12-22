import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/custom_loading_indicator.dart';
import 'package:real_estate_app/core/widgets/custom_text_field.dart';
import 'package:real_estate_app/features/add_property/data/models/uploaded_image_model.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/custom_field_label.dart';
import 'package:real_estate_app/features/add_property/presentation/widgets/media_upload/image_preview_tile.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_server_image.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_media_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_media_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_property_section_card.dart';

class EditMediaSection extends StatefulWidget {
  const EditMediaSection({
    super.key,
    required this.expanded,
    required this.onToggle,
  });

  final bool expanded;
  final VoidCallback onToggle;

  @override
  State<EditMediaSection> createState() => _EditMediaSectionState();
}

class _EditMediaSectionState extends State<EditMediaSection> {
  late final TextEditingController _videoLinkController;

  @override
  void initState() {
    super.initState();
    _videoLinkController = TextEditingController(
      text: context.read<EditPropertyMediaCubit>().state.videoLink,
    );
  }

  @override
  void dispose() {
    _videoLinkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaCubit = context.read<EditPropertyMediaCubit>();
    return EditPropertySectionCard(
      title: 'الصور والوسائط',
      icon: Icons.photo_library_outlined,
      expanded: widget.expanded,
      onToggle: widget.onToggle,
      child: BlocBuilder<EditPropertyMediaCubit, EditPropertyMediaState>(
        builder: (context, state) {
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
                _msg(state.validationErrorMessage!, AppColors.redColor),
              ],
              SizedBox(height: AppSpacing.v16),
              const CustomFieldLabel(label: 'الصور المحفوظة على الخادم'),
              SizedBox(height: AppSpacing.v8),
              if (state.serverImages.isEmpty)
                _msg(
                  'لا تتوفر بيانات صور محفوظة للعرض',
                  AppColors.colorTextSecondary,
                ),
              if (state.selectedServerImages.isNotEmpty)
                _serverWrap(
                  state.selectedServerImages,
                  false,
                  mediaCubit,
                  state.isUploadingMedia,
                ),
              if (state.removedServerImages.isNotEmpty) ...[
                SizedBox(height: AppSpacing.v12),
                _msg(
                  'سيتم حذف الصور المحددة عند حفظ التغييرات',
                  AppColors.redColor,
                ),
                SizedBox(height: AppSpacing.v8),
                _serverWrap(
                  state.removedServerImages,
                  true,
                  mediaCubit,
                  state.isUploadingMedia,
                ),
              ],
              SizedBox(height: AppSpacing.v16),
              const CustomFieldLabel(label: 'صور جديدة من الجهاز'),
              SizedBox(height: AppSpacing.v8),
              if (state.localUploads.isEmpty)
                _msg('لم يتم اختيار صور جديدة', AppColors.colorTextSecondary)
              else
                Wrap(
                  spacing: AppSpacing.s8,
                  runSpacing: AppSpacing.v8,
                  children: [
                    for (final item in state.localUploads)
                      _MediaTile(
                        key: ValueKey('local-${item.id}'),
                        badge: _localBadge(item).$1,
                        badgeColor: _localBadge(item).$2,
                        child: ImagePreviewTile(
                          image: item,
                          onRemove: state.isUploadingMedia
                              ? null
                              : () =>
                                    mediaCubit.removeLocalImage(item.localPath),
                        ),
                      ),
                  ],
                ),
              if (state.isUploadingMedia) ...[
                SizedBox(height: AppSpacing.v8),
                Row(
                  children: [
                    CustomLoadingIndicator(
                      size: 16.r,
                      strokeWidth: 2,
                      center: false,
                    ),
                    SizedBox(width: AppSpacing.s8),
                    _msg('جارٍ حفظ الصور...', AppColors.normalBlue),
                  ],
                ),
              ],
              if (state.uploadErrorMessage != null) ...[
                SizedBox(height: AppSpacing.v8),
                _msg(state.uploadErrorMessage!, AppColors.redColor),
              ],
              SizedBox(height: AppSpacing.v12),
              OutlinedButton.icon(
                onPressed: state.isPickingImages || state.isUploadingMedia
                    ? null
                    : mediaCubit.pickImages,
                icon: state.isPickingImages
                    ? CustomLoadingIndicator(
                        size: 18.r,
                        strokeWidth: 2,
                        center: false,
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
                _msg(state.selectionErrorMessage!, AppColors.redColor),
              ],
              SizedBox(height: AppSpacing.v16),
              CustomTextField(
                controller: _videoLinkController,
                label: 'رابط الفيديو',
                hint: 'أدخل رابط الفيديو',
                fillColor: AppColors.lightGoldHover,
                onChanged: mediaCubit.updateVideoLink,
              ),
            ],
          );
        },
      ),
    );
  }

  (String, Color) _localBadge(UploadedImageModel item) =>
      switch (item.uploadStatus) {
        MediaUploadStatus.local => ('جديدة', AppColors.normalBlue),
        MediaUploadStatus.uploading => ('جارٍ الرفع', AppColors.normalBlue),
        MediaUploadStatus.uploaded => (
          'تم الرفع',
          AppColors.confirmedAppointmentStatus,
        ),
        MediaUploadStatus.failed => ('فشل الرفع', AppColors.redColor),
      };

  Widget _msg(String message, Color color) => Text(
    message,
    style: TextStyle(color: color, fontSize: 12.sp),
  );

  Widget _serverWrap(
    List<EditPropertyServerImage> images,
    bool markedForRemoval,
    EditPropertyMediaCubit cubit,
    bool isBusy,
  ) => Wrap(
    spacing: AppSpacing.s8,
    runSpacing: AppSpacing.v8,
    children: [
      for (final image in images)
        _MediaTile(
          key: ValueKey(
            '${markedForRemoval ? 'removed' : 'server'}-${image.id}',
          ),
          badge: markedForRemoval
              ? 'محددة للإزالة'
              : (image.isPrimary ? 'رئيسية • محفوظة' : 'محفوظة'),
          badgeColor: markedForRemoval
              ? AppColors.redColor
              : AppColors.normalBlue,
          markedForRemoval: markedForRemoval,
          actionIcon: markedForRemoval ? Icons.undo : Icons.close,
          onAction: isBusy
              ? null
              : () => cubit.toggleServerImageRemoval(image.id),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 106.w,
              height: 86.h,
              child: CachedNetworkImage(
                imageUrl: image.url,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => const ColoredBox(
                  color: AppColors.lightGrey,
                  child: Center(
                    child: Icon(
                      Icons.broken_image_outlined,
                      color: AppColors.darkGrey,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
    ],
  );
}

class _MediaTile extends StatelessWidget {
  const _MediaTile({
    super.key,
    required this.child,
    required this.badge,
    required this.badgeColor,
    this.markedForRemoval = false,
    this.actionIcon,
    this.onAction,
  });

  final Widget child;
  final String badge;
  final Color badgeColor;
  final bool markedForRemoval;
  final IconData? actionIcon;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 106.w,
    height: 110.h,
    child: Stack(
      children: [
        child,
        if (markedForRemoval)
          Positioned.fill(
            bottom: 24.h,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.darkerBlue.withValues(alpha: 0.52),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        if (actionIcon != null && onAction != null)
          PositionedDirectional(
            top: 6,
            end: 6,
            child: GestureDetector(
              onTap: onAction,
              child: CircleAvatar(
                radius: 11.r,
                backgroundColor: AppColors.darkerBlue.withValues(alpha: 0.72),
                child: Icon(actionIcon, size: 14.r, color: Colors.white),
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
            style: TextStyle(color: badgeColor, fontSize: 10.sp),
          ),
        ),
      ],
    ),
  );
}
