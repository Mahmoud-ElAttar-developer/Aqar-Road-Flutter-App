import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_estate_app/core/theme/app_spacing.dart';
import 'package:real_estate_app/core/theme/app_text_styles.dart';

class PropertyLocationWidget extends StatelessWidget {
  final String address;

  const new({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: AppSpacing.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset('assets/icons/location.svg'),
              SizedBox(width: AppSpacing.s4),
              Text(
                address,
                style: AppTextStyles.cairoFont12DarkBlueHoverSemiBoldW600(
                  fontSize: 14,
                  height: 1.0,
                  color: Color(0xff74777f),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.v8),
          Padding(
            padding: EdgeInsetsGeometry.only(right: AppSpacing.s16),
            child: Text(
              'عرض على الخريطة',
              style: AppTextStyles.cairoFont14PrimaryRegularW400(
                height: 1.0,
                color: Color(0xff000000),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
