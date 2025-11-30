import 'package:flutter/material.dart';
import '../../data/models/destination_model.dart';
import 'destination_card.dart';

class GridDestinationList extends StatelessWidget {
  final List<DestinationModel> destinations;
  final String title;
  final int crossAxisCount;
  final double childAspectRatio;

  const GridDestinationList({
    Key? key,
    required this.destinations,
    this.title = 'Popular Destinations',
    this.crossAxisCount = 4,
    this.childAspectRatio = 0.75,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              childAspectRatio: childAspectRatio,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
            ),
            itemCount: destinations.length,
            itemBuilder: (context, index) {
              return DestinationCard(destination: destinations[index]);
            },
          ),
        ),
      ],
    );
  }
}
