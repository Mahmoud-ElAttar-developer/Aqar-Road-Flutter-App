import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:real_estate_app/core/di/injection_container.dart';
import 'package:real_estate_app/core/theme/app_colors.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/widgets/shared_widgets/app_bar_shared/custom_app_bar.dart';
import 'package:real_estate_app/features/edit_property/data/repositories/edit_property_repository.dart';
import 'package:real_estate_app/features/edit_property/presentation/models/edit_property_server_image.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_media_cubit.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property/edit_property_state.dart';
import 'package:real_estate_app/features/edit_property/presentation/view_models/edit_property_demo_data.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_property_form_fields.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_property_section_card.dart';
import 'package:real_estate_app/features/edit_property/presentation/widgets/edit_property_summary_header.dart';
import 'package:real_estate_app/features/edit_property/presentation/validators/edit_property_validator.dart';
import 'package:real_estate_app/features/home/data/models/property_card_model.dart';

class EditPropertyView extends StatelessWidget {
  const EditPropertyView({
    super.key,
    this.propertyId = '',
    this.property,
    this.initialServerImages = const [],
    this.repository,
    this.mediaCubit,
    this.isDemoPreview = false,
  });

  final String propertyId;
  final PropertyCardModel? property;
  final List<EditPropertyServerImage> initialServerImages;
  final EditPropertyRepository? repository;
  final EditPropertyMediaCubit? mediaCubit;
  final bool isDemoPreview;

  @override
  Widget build(BuildContext context) {
    final demoData = isDemoPreview
        ? EditPropertyDemoData.forProperty(property)
        : null;
    final editRepository = isDemoPreview
        ? null
        : repository ?? getIt<EditPropertyRepository>();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => EditPropertyCubit(
            propertyId: propertyId,
            repository: editRepository,
            demoData: demoData,
          )..loadProperty(),
        ),
        if (mediaCubit case final cubit?)
          BlocProvider<EditPropertyMediaCubit>.value(value: cubit)
        else
          BlocProvider(
            create: (_) =>
                EditPropertyMediaCubit(serverImages: initialServerImages),
          ),
      ],
      child: const _EditPropertyScreen(),
    );
  }
}

class _EditPropertyScreen extends StatefulWidget {
  const _EditPropertyScreen();

  @override
  State<_EditPropertyScreen> createState() => _EditPropertyScreenState();
}

class _EditPropertyScreenState extends State<_EditPropertyScreen> {
  final Set<int> _expandedSections = {0};
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _mediaSectionKey = GlobalKey(debugLabel: 'media-section');
  late final Map<EditPropertyField, GlobalKey> _fieldKeys = {
    for (final field in EditPropertyField.values)
      field: GlobalKey(debugLabel: field.name),
  };
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _priceController;
  late final TextEditingController _areaController;
  late final TextEditingController _bedroomsController;
  late final TextEditingController _bathroomsController;
  late final TextEditingController _floorController;
  late final TextEditingController _neighborhoodController;
  late final TextEditingController _addressController;
  late final TextEditingController _postalCodeController;
  late final TextEditingController _videoLinkController;

  @override
  void initState() {
    super.initState();
    final state = context.read<EditPropertyCubit>().state;
    _titleController = TextEditingController(text: state.title);
    _descriptionController = TextEditingController(text: state.description);
    _priceController = TextEditingController(
      text: state.price == null ? '' : state.price!.toStringAsFixed(0),
    );
    _areaController = TextEditingController(
      text: state.areaSize == null ? '' : state.areaSize!.toStringAsFixed(0),
    );
    _bedroomsController = TextEditingController(
      text: state.bedroomsCount?.toString() ?? '',
    );
    _bathroomsController = TextEditingController(
      text: state.bathroomsCount?.toString() ?? '',
    );
    _floorController = TextEditingController(
      text: state.floor?.toString() ?? '',
    );
    _neighborhoodController = TextEditingController(
      text: state.neighborhood ?? '',
    );
    _addressController = TextEditingController(text: state.address);
    _postalCodeController = TextEditingController(text: state.postalCode);
    _videoLinkController = TextEditingController(text: state.videoLink);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _areaController.dispose();
    _bedroomsController.dispose();
    _bathroomsController.dispose();
    _floorController.dispose();
    _neighborhoodController.dispose();
    _addressController.dispose();
    _postalCodeController.dispose();
    _videoLinkController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    final firstInvalidField = context
        .read<EditPropertyCubit>()
        .validateFields();
    if (firstInvalidField != null) {
      _expandAndScrollTo(
        EditPropertyValidator.sectionFor(firstInvalidField),
        _fieldKeys[firstInvalidField]!,
      );
      return;
    }

    await context.read<EditPropertyCubit>().saveProperty();
  }

  void _syncControllers(EditPropertyState state) {
    _titleController.text = state.title;
    _descriptionController.text = state.description;
    _priceController.text = state.price?.toString() ?? '';
    _areaController.text = state.areaSize?.toString() ?? '';
    _bedroomsController.text = state.bedroomsCount?.toString() ?? '';
    _bathroomsController.text = state.bathroomsCount?.toString() ?? '';
    _floorController.text = state.floor?.toString() ?? '';
    _neighborhoodController.text = state.neighborhood ?? '';
    _addressController.text = state.address;
    _postalCodeController.text = state.postalCode;
    _videoLinkController.text = state.videoLink;
  }

  void _showSaveFeedback(BuildContext context, EditPropertyState state) {
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    if (state.saveStatus == EditPropertySaveStatus.failed) {
      messenger.showSnackBar(
        SnackBar(content: Text(state.saveErrorMessage ?? 'تعذر حفظ التغييرات')),
      );
      return;
    }
    if (state.saveStatus != EditPropertySaveStatus.succeeded) return;

    final mediaState = context.read<EditPropertyMediaCubit>().state;
    final hasPendingMedia =
        mediaState.localImages.isNotEmpty ||
        mediaState.removedServerImageIds.isNotEmpty;
    if (hasPendingMedia) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text('تم حفظ بيانات العقار فقط، ولم يتم حفظ تغييرات الصور'),
        ),
      );
      return;
    }

    messenger.showSnackBar(
      const SnackBar(content: Text('تم حفظ التغييرات بنجاح')),
    );
    Navigator.of(context).pop(true);
  }

  void _expandAndScrollTo(int section, GlobalKey targetKey) {
    setState(() {
      _expandedSections.add(section);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 200));
      if (!mounted) return;
      final targetContext = targetKey.currentContext;
      if (targetContext == null || !targetContext.mounted) return;
      await Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 350),
        alignment: 0.12,
      );
    });
  }

  void _toggleSection(int index) {
    setState(() {
      if (_expandedSections.contains(index)) {
        _expandedSections.remove(index);
      } else {
        _expandedSections.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.lightGold,
        appBar: const CustomAppBar(title: 'تعديل العقار', showBackButton: true),
        body: BlocConsumer<EditPropertyCubit, EditPropertyState>(
          listenWhen: (previous, current) =>
              (current.status == EditPropertyStatus.loaded &&
                  previous.status != EditPropertyStatus.loaded) ||
              previous.saveStatus != current.saveStatus,
          listener: (context, state) {
            if (state.status == EditPropertyStatus.loaded) {
              _syncControllers(state);
            }
            if (state.saveStatus == EditPropertySaveStatus.failed ||
                state.saveStatus == EditPropertySaveStatus.succeeded) {
              _showSaveFeedback(context, state);
            }
          },
          builder: (context, state) {
            if (state.status == EditPropertyStatus.loading ||
                state.status == EditPropertyStatus.initial) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.normalGold),
              );
            }
            if (state.status == EditPropertyStatus.loadFailure) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.loadErrorMessage ?? 'تعذر تحميل بيانات العقار',
                      textAlign: TextAlign.center,
                    ),
                    TextButton(
                      onPressed: context.read<EditPropertyCubit>().loadProperty,
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              );
            }
            if (state.initialData == null) {
              return const Center(child: Text('تعذر تحميل بيانات العقار'));
            }

            final sections = <({String title, IconData icon})>[
              (title: 'المعلومات الأساسية', icon: Icons.home_outlined),
              (title: 'السعر', icon: Icons.payments_outlined),
              (title: 'تفاصيل العقار', icon: Icons.grid_view_outlined),
              (title: 'الموقع', icon: Icons.location_on_outlined),
              (title: 'الصور والوسائط', icon: Icons.photo_library_outlined),
            ];

            return SingleChildScrollView(
              controller: _scrollController,
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.s16,
                vertical: AppSpacing.v16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  EditPropertySummaryHeader(data: state.initialData!),
                  SizedBox(height: AppSpacing.v12),
                  for (
                    var sectionIndex = 0;
                    sectionIndex < sections.length;
                    sectionIndex++
                  ) ...[
                    EditPropertySectionCard(
                      key: sectionIndex == 4 ? _mediaSectionKey : null,
                      title: sections[sectionIndex].title,
                      icon: sections[sectionIndex].icon,
                      expanded: _expandedSections.contains(sectionIndex),
                      onToggle: () => _toggleSection(sectionIndex),
                      child: EditPropertyFormFields(
                        section: sectionIndex,
                        titleController: _titleController,
                        descriptionController: _descriptionController,
                        priceController: _priceController,
                        areaController: _areaController,
                        bedroomsController: _bedroomsController,
                        bathroomsController: _bathroomsController,
                        floorController: _floorController,
                        neighborhoodController: _neighborhoodController,
                        addressController: _addressController,
                        postalCodeController: _postalCodeController,
                        videoLinkController: _videoLinkController,
                        fieldKeys: _fieldKeys,
                      ),
                    ),
                    SizedBox(height: AppSpacing.v12),
                  ],
                  ElevatedButton.icon(
                    onPressed: state.saveStatus == EditPropertySaveStatus.saving
                        ? null
                        : _saveChanges,
                    icon: state.saveStatus == EditPropertySaveStatus.saving
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.save_outlined),
                    label: const Text('حفظ التغييرات'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.normalBlue,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: AppSpacing.v12),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
