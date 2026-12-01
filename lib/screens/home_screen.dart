import 'package:flutter/material.dart';
import '../base/res/styles/app_styles.dart';
import '../base/utils/all_json.dart';
import '../base/widgets/app_double_text.dart';
import '../base/widgets/hotel.dart';
import '../base/widgets/ticket_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,
      body: ListView(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Good morning", style: AppStyles.headLineStyle3),
                        const SizedBox(height: 5),
                        Text("Book Tickets", style: AppStyles.headLineStyle1),
                      ],
                    ),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: const DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage("assets/logo.jpg"),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color(0xFFF4F6FD),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: Color(0xFFBFC205)),
                      const SizedBox(width: 8),
                      Text("Search", style: AppStyles.headLineStyle4),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                AppDoubleText(
                  bigText: "Upcoming Flights",
                  smallText: "View all",
                  func: () => Navigator.pushNamed(context, "/all_tickets"),
                ),
                const SizedBox(height: 20),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ticketList.take(2).toList().asMap().entries.map((entry) {
                      int index = entry.key;
                      var singleTicket = entry.value;
                      return GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            "/ticket_screen",
                            arguments: {"index": index},
                          );
                        },
                        child: TicketView(ticket: singleTicket),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 40),
                AppDoubleText(
                  bigText: "Hotels",
                  smallText: "View all",
                  func: () => Navigator.pushNamed(context, "/all_hotels"),
                ),
                const SizedBox(height: 20),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: hotelList
                        .asMap()
                        .entries
                        .map(
                          (entry) => GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            "/hotel_detail",
                            arguments: {"index": entry.key},
                          );
                        },
                        child: Hotel(hotel: entry.value),
                      ),
                    )
                        .toList(),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}