import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'custom_property_feature.dart';

class CustomCardDetails extends StatelessWidget {
  final String title;
  final String location;
  final int bathrooms;
  final int bedrooms;
  final double area;
  final String price;
  final String savedTime;

  const CustomCardDetails({
    super.key,
    required this.title,
    required this.location,
    required this.bathrooms,
    required this.bedrooms,
    required this.area,
    required this.price,
    required this.savedTime,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/images/location.svg',
                      width: 24,
                      height: 24,
                    ),
                    const SizedBox(width: 2),
                    Expanded(
                      child: Text(
                        location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF5E5D5D),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 4),

          Wrap(
            spacing: 14,
            runSpacing: 4,
            children: [
              CustomPropertyFeature(
                iconPath: 'assets/images/bathroom.svg',
                text: '$bathrooms حمام',
              ),
              CustomPropertyFeature(
                iconPath: 'assets/images/bedroom.svg',
                text: '$bedrooms غرف',
              ),
              CustomPropertyFeature(
                iconPath: 'assets/images/area.svg',
                text: '$area م2',
              ),
            ],
          ),

          const SizedBox(height: 4),

          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '$price جنيه',
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF6F643D),
              ),
            ),
          ),

          const SizedBox(height: 4),

          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              savedTime,
              style: const TextStyle(
                fontFamily: 'Cairo',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF74777F),
              ),
            ),
          ),
        ],
      ),
    );
  }
}