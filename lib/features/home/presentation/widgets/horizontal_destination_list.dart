import 'package:flutter/material.dart';
import '../../data/models/destination_model.dart';
import 'destination_card.dart';

class HorizontalDestinationList extends StatelessWidget {
  final List<DestinationModel> destinations;
  final String title;
  final double cardWidth;
  final double cardHeight;

  const HorizontalDestinationList({
    Key? key,
    required this.destinations,
    this.title = 'Popular Destinations',
    this.cardWidth = 160,
    this.cardHeight = 200,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: List.generate(
              destinations.length,
              (index) => Padding(
                padding: EdgeInsets.only(
                  right: index == destinations.length - 1 ? 0 : 12,
                ),
                child: DestinationCard(
                  destination: destinations[index],
                  width: cardWidth,
                  height: cardHeight,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
