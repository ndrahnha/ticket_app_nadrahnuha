import 'package:flutter/material.dart';
import '../base/res/styles/app_styles.dart';
import '../base/utils/all_json.dart';
import '../base/widgets/hotel_grid_view.dart';

class AllHotels extends StatelessWidget {
  const AllHotels({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      appBar: AppBar(
        title: const Text("All Hotels"),
        backgroundColor: AppStyles.bgColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.0,
            mainAxisSpacing: 16.0,
            childAspectRatio: 0.9,
          ),
          itemCount: hotelList.length,
          itemBuilder: (context, index) {
            var singleHotel = hotelList[index];
            return GestureDetector(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  "/hotel_detail",
                  arguments: {"index": index},
                );
              },
              child: HotelGridView(hotel: singleHotel),
            );
          },
        ),
      ),
    );
  }
}