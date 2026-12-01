import 'package:flutter/material.dart';
import '../res/styles/app_styles.dart';

class HotelGridView extends StatelessWidget {
  final Map<String, dynamic> hotel;
  const HotelGridView({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        color: AppStyles.primaryColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(hotel['image'] as String),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 6),
            child: Text(
              hotel['place'] as String,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppStyles.headLineStyle3.copyWith(color: AppStyles.khakiColor),
            ),
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  hotel['destination'] as String,
                  style: AppStyles.headLineStyle4.copyWith(color: Colors.white),
                ),
                Text(
                  "\$${hotel['price']}/night",
                  style: AppStyles.headLineStyle4.copyWith(color: AppStyles.khakiColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}