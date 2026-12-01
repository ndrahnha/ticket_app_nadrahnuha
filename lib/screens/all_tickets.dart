import 'package:flutter/material.dart';
import '../base/utils/all_json.dart';
import '../base/widgets/ticket_view.dart';

class AllTickets extends StatelessWidget {
  const AllTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Tickets"),
      ),
      body: ListView(
        children: [
          SingleChildScrollView(
            child: Column(
              children: ticketList.asMap().entries.map((entry) {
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
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    child: TicketView(
                      ticket: singleTicket,
                      wholeScreen: true,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}