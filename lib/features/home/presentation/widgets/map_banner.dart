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

    return Container(
      width: double.infinity,
      height: 130.h,
      margin: EdgeInsets.symmetric(vertical: 28.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        textDirection: TextDirection.ltr,
        children: [
          // Map Illustration
          Image.asset(
            'assets/images/map_illustration.png',
            width: 150.w,
            height: 100.h,
            fit: BoxFit.contain,
          ),

          SizedBox(width: 12.w),

          // Text Content
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title with SVG Icon
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/images/location.svg',
                      width: 16.w,
                      height: 16.h,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        loc.chooseLocationOnMap,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 5.h),

                // Description
                Text(
                  loc.findNearbyProperties,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    fontSize: 11.sp,
                    height: 1.4,
                    color: Colors.black54,
                  ),
                ),

                SizedBox(height: 6.h),

                // Explore Map Button
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: OutlinedButton(
                    onPressed:
                        onExploreMap ??
                        () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'سيتم تفعيل هذه الميزة في Sprint 3',
                              ),
                            ),
                          );
                        },

                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black87,
                      side: BorderSide(color: Colors.black26, width: 1.w),
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 3.h,
                      ),
                      minimumSize: Size(0, 28.h),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: Text(
                      loc.exploreMap,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                      ),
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
