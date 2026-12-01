import 'package:flutter/material.dart';

class AppTicketTabs extends StatelessWidget {
  final String firstTab;
  final String secondTab;

  const AppTicketTabs({
    super.key,
    required this.firstTab,
    required this.secondTab,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: const Color(0xFFF4F6FD),
      ),
      child: Row(
        children: [
          // Left Tab (Active white pill)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 7),
            width: size.width * 0.44,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.horizontal(left: Radius.circular(50)),
            ),
            child: Center(child: Text(firstTab)),
          ),
          // Right Tab (Transparent)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 7),
            width: size.width * 0.44,
            decoration: const BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.horizontal(right: Radius.circular(50)),
            ),
            child: Center(child: Text(secondTab)),
          ),
        ],
      ),
    );
  }
}