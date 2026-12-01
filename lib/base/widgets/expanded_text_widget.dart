import 'package:flutter/material.dart';
import '../res/styles/app_styles.dart';

class ExpandedTextWidget extends StatefulWidget {
  final String text;
  const ExpandedTextWidget({super.key, required this.text});

  @override
  State<ExpandedTextWidget> createState() => _ExpandedTextWidgetState();
}

class _ExpandedTextWidgetState extends State<ExpandedTextWidget> {
  late String firstHalf;
  late String secondHalf;
  bool isExpanded = false;

  @override
  void initState() {
    super.initState();
    // Split text if it is longer than 150 characters
    if (widget.text.length > 150) {
      firstHalf = widget.text.substring(0, 150);
      secondHalf = widget.text.substring(150, widget.text.length);
    } else {
      firstHalf = widget.text;
      secondHalf = "";
    }
  }

  @override
  Widget build(BuildContext context) {
    // If the text is short, just display it normally without a toggle button
    if (secondHalf.isEmpty) {
      return Text(
        firstHalf,
        style: AppStyles.textStyle,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isExpanded ? (firstHalf + secondHalf) : ("$firstHalf..."),
          style: AppStyles.textStyle,
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Row(
            children: [
              Text(
                isExpanded ? "Less" : "More",
                style: AppStyles.textStyle.copyWith(color: AppStyles.primaryColor),
              ),
              Icon(
                isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                color: AppStyles.primaryColor,
              ),
            ],
          ),
        ),
      ],
    );
  }
}