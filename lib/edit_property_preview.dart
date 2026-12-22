import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:real_estate_app/features/edit_property/presentation/views/edit_property_view.dart';
import 'package:real_estate_app/features/home/data/models/property_card_model.dart';

void main() {
  runApp(const EditPropertyPreviewApp());
}

class EditPropertyPreviewApp extends StatelessWidget {
  const EditPropertyPreviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: EditPropertyView(
          propertyId: 'preview-demo-not-saved',
          property: _previewDemoProperty,
          isDemoPreview: true,
        ),
      ),
    );
  }
}

const PropertyCardModel _previewDemoProperty = PropertyCardModel(
  id: 'preview-demo-not-saved',
  title: 'معاينة تجريبية فقط - لا يمثل عقارًا محفوظًا',
  purpose: 'Sale',
  status: 'DEMO ONLY - NOT SAVED',
  propertyType: 'شقة تجريبية',
  price: 0,
  currency: 'EGP',
  areaSize: 0,
  bedroomsCount: 0,
  bathroomsCount: 0,
  primaryImage: null,
  city: 'مدينة تجريبية',
  state: '',
);
