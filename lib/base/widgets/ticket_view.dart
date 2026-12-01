import 'package:flutter/material.dart';
import '../res/styles/app_styles.dart';
import 'app_layoutbuilder_widget.dart';
import 'big_dot.dart';

class TicketView extends StatelessWidget {
  final Map<String, dynamic> ticket;
  final bool wholeScreen;
  final bool? isColor;

  const TicketView({
    super.key,
    required this.ticket,
    this.wholeScreen = false,
    this.isColor,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      width: size.width * 0.85,
      height: 189,
      child: Container(
        margin: EdgeInsets.only(right: wholeScreen == true ? 0 : 16),
        child: Column(
          children: [
            // 1. Top Section (Blue on Home, White on Tickets Tab)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isColor == null ? AppStyles.ticketBlue : Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(21),
                  topRight: Radius.circular(21),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        ticket['from']['code'] as String,
                        style: isColor == null
                            ? AppStyles.headLineStyle3.copyWith(color: Colors.white)
                            : AppStyles.headLineStyle3.copyWith(color: Colors.black),
                      ),
                      const Spacer(),
                      BigDot(isColor: isColor),
                      Expanded(
                        child: Stack(
                          children: [
                            SizedBox(
                              height: 24,
                              child: AppLayoutBuilderWidget(
                                randomDivider: 6,
                                isColor: isColor,
                              ),
                            ),
                            Center(
                              child: Transform.rotate(
                                angle: 1.57,
                                child: Icon(
                                  Icons.local_airport_rounded,
                                  color: isColor == null
                                      ? Colors.white
                                      : const Color(0xFF8ACCF7),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      BigDot(isColor: isColor),
                      const Spacer(),
                      Text(
                        ticket['to']['code'] as String,
                        style: isColor == null
                            ? AppStyles.headLineStyle3.copyWith(color: Colors.white)
                            : AppStyles.headLineStyle3.copyWith(color: Colors.black),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 100,
                        child: Text(
                          ticket['from']['name'] as String,
                          style: isColor == null
                              ? AppStyles.headLineStyle4.copyWith(color: Colors.white)
                              : AppStyles.headLineStyle4,
                        ),
                      ),
                      Text(
                        ticket['flying_time'] as String,
                        style: isColor == null
                            ? AppStyles.headLineStyle4.copyWith(color: Colors.white)
                            : AppStyles.headLineStyle4.copyWith(color: Colors.black),
                      ),
                      SizedBox(
                        width: 100,
                        child: Text(
                          ticket['to']['name'] as String,
                          textAlign: TextAlign.end,
                          style: isColor == null
                              ? AppStyles.headLineStyle4.copyWith(color: Colors.white)
                              : AppStyles.headLineStyle4,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 2. Middle Perforated Divider
            Container(
              color: isColor == null ? AppStyles.ticketOrange : Colors.white,
              child: Row(
                children: [
                  SizedBox(
                    height: 20,
                    width: 10,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppStyles.bgColor,
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: AppLayoutBuilderWidget(
                        randomDivider: 15,
                        width: 5,
                        isColor: isColor,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                    width: 10,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppStyles.bgColor,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 3. Bottom Section (Orange on Home, White on Tickets Tab)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isColor == null ? AppStyles.ticketOrange : Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(isColor == null ? 21 : 0),
                  bottomRight: Radius.circular(isColor == null ? 21 : 0),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ticket['date'] as String,
                        style: isColor == null
                            ? AppStyles.headLineStyle3.copyWith(color: Colors.white)
                            : AppStyles.headLineStyle3.copyWith(color: Colors.black),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Date",
                        style: isColor == null
                            ? AppStyles.headLineStyle4.copyWith(color: Colors.white)
                            : AppStyles.headLineStyle4,
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        ticket['departure_time'] as String,
                        style: isColor == null
                            ? AppStyles.headLineStyle3.copyWith(color: Colors.white)
                            : AppStyles.headLineStyle3.copyWith(color: Colors.black),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Departure time",
                        style: isColor == null
                            ? AppStyles.headLineStyle4.copyWith(color: Colors.white)
                            : AppStyles.headLineStyle4,
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        ticket['number'].toString(),
                        style: isColor == null
                            ? AppStyles.headLineStyle3.copyWith(color: Colors.white)
                            : AppStyles.headLineStyle3.copyWith(color: Colors.black),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Number",
                        style: isColor == null
                            ? AppStyles.headLineStyle4.copyWith(color: Colors.white)
                            : AppStyles.headLineStyle4,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}