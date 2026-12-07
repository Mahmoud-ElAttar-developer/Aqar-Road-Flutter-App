import 'package:flutter/material.dart';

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
          // عنوان العقار والموقع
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
                    const Icon(
                      Icons.location_on_outlined,
                      color: Color(0xFF6F643D),
                      size: 24,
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

          // مواصفات العقار
          Wrap(
            spacing: 14,
            runSpacing: 4,
            children: [
              buildFeature(
                Icons.bathtub_outlined,
                '$bathrooms حمام',
              ),

              buildFeature(
                Icons.bed_outlined,
                '$bedrooms غرف',
              ),

              buildFeature(
                Icons.aspect_ratio,
                '${area.toStringAsFixed(0)} م²',
              ),
            ],
          ),

          const SizedBox(height: 4),

          // سعر العقار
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

          // وقت حفظ العقار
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

  // تصميم مشترك لمواصفات العقار
  Widget buildFeature(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 24,
          color: const Color(0xFF6F643D),
        ),

        const SizedBox(width: 4),

        Text(
          text,
          style: const TextStyle(
            fontFamily: 'Cairo',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1C2638),
          ),
        ),
      ],
    );
  }
}