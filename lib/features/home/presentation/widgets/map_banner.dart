import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:real_estate_app/l10n/app_localizations.dart';

class MapBanner extends StatelessWidget {
  final VoidCallback? onExploreMap;

  const MapBanner({super.key, this.onExploreMap});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';

    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(vertical: 20.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        textDirection: TextDirection.ltr,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 4,
            child: Image.asset(
              'assets/images/map_illustration.png',
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            flex: 6,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/images/location.svg',
                      width: 16.w,
                      height: 16.w,
                    ),
                    SizedBox(width: 5.w),
                    Expanded(
                      child: Text(
                        loc.chooseLocationOnMap,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: isEnglish ? 12.sp : 13.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: isEnglish ? 3.h : 5.h),
                Text(
                  loc.findNearbyProperties,
                  maxLines: isEnglish ? 2 : 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.sp,
                    height: isEnglish ? 1.15 : 1.3,
                    color: Colors.black54,
                  ),
                ),
                SizedBox(height: isEnglish ? 4.h : 6.h),
                OutlinedButton(
                  onPressed:
                      onExploreMap ??
                      () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('سيتم تفعيل هذه الميزة في Sprint 3'),
                          ),
                        );
                      },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.black87,
                    side: BorderSide(color: Colors.black26, width: 1.w),
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 2.h,
                    ),
                    minimumSize: Size(0, 26.h),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  child: Text(
                    loc.exploreMap,
                    style: TextStyle(
                      fontSize: isEnglish ? 10.sp : 11.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
