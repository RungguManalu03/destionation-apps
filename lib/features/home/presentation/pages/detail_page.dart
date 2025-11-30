import 'package:apps/shared/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import '../../data/models/destination_model.dart';
import '../../../../shared/utils/responsive_helper.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../config/theme/app_colors.dart';

class DetailPage extends StatelessWidget {
  final DestinationModel destination;

  const DetailPage({Key? key, required this.destination}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.blackColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Details',
          style: AppTextStyles.blackTextStyle(
            fontWeight: kSemiBold,
            fontSize: 18,
          ),
        ),
        centerTitle: false,
      ),
      body: isMobile
          ? _buildMobileLayout(context)
          : _buildDesktopLayout(context),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                height: 350,
                decoration: BoxDecoration(
                  color: AppColors.grayColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                  child: Image.network(
                    destination.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.lightGrayColor,
                        child: const Center(
                          child: Icon(Icons.image_not_supported, size: 60),
                        ),
                      );
                    },
                  ),
                ),
              ),

              Positioned(
                bottom: 90,
                left: 24,
                right: 24,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            destination.name,
                            style: AppTextStyles.whiteTextStyle(
                              fontWeight: kBold,
                              fontSize: 24,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.whiteColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 18,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                destination.rating.toStringAsFixed(1),
                                style: AppTextStyles.blackTextStyle(
                                  fontWeight: kSemiBold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      destination.location,
                      style: AppTextStyles.whiteTextStyle(
                        fontWeight: kRegular,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                top: 280,
                left: 24,
                right: 24,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'About',
                        style: AppTextStyles.blackTextStyle(
                          fontWeight: kSemiBold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        destination.description,
                        style: AppTextStyles.blackTextStyle(
                          fontWeight: kRegular,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                      const SizedBox(height: 24),

                      Text(
                        'Photos',
                        style: AppTextStyles.blackTextStyle(
                          fontWeight: kSemiBold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: List.generate(
                          3,
                          (index) => Padding(
                            padding: EdgeInsets.only(
                              right: index == 2 ? 0 : 12,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                width: 70,
                                height: 70,
                                color: AppColors.grayColor,
                                child: Image.network(
                                  destination.imageUrl,
                                  fit: BoxFit.cover,
                                  loadingBuilder:
                                      (context, child, loadingProgress) {
                                        if (loadingProgress == null)
                                          return child;
                                        return Center(
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            value:
                                                loadingProgress
                                                        .expectedTotalBytes !=
                                                    null
                                                ? loadingProgress
                                                          .cumulativeBytesLoaded /
                                                      loadingProgress
                                                          .expectedTotalBytes!
                                                : null,
                                          ),
                                        );
                                      },
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: AppColors.lightGrayColor,
                                      child: const Icon(
                                        Icons.image_not_supported,
                                        size: 30,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      Text(
                        'Interests',
                        style: AppTextStyles.blackTextStyle(
                          fontWeight: kSemiBold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildInterestsGrid(),
                      const SizedBox(height: 24),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'IDR ${_formatPrice(destination.price)}',
                                style: AppTextStyles.blueTextStyle(
                                  fontWeight: kSemiBold,
                                  fontSize: 18,
                                ),
                              ),
                              Text(
                                'per orang',
                                style: AppTextStyles.darkGrayTextStyle(
                                  fontWeight: kRegular,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          CustomButton(
                            label: 'Book Now',
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Booking ${destination.name}...',
                                  ),
                                  backgroundColor: AppColors.blueColor,
                                ),
                              );
                            },
                            width: 150,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 450),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  height: 500,
                  decoration: BoxDecoration(
                    color: AppColors.grayColor,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Image.network(
                    destination.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.lightGrayColor,
                        child: const Center(
                          child: Icon(Icons.image_not_supported, size: 80),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(width: 40),

            Expanded(
              flex: 1,
              child: Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            destination.name,
                            style: AppTextStyles.blackTextStyle(
                              fontWeight: kBold,
                              fontSize: 28,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.amber.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 20,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                destination.rating.toStringAsFixed(1),
                                style: AppTextStyles.blackTextStyle(
                                  fontWeight: kSemiBold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      destination.location,
                      style: AppTextStyles.darkGrayTextStyle(
                        fontWeight: kRegular,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 32),

                    Text(
                      'About',
                      style: AppTextStyles.blackTextStyle(
                        fontWeight: kSemiBold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      destination.description,
                      style: AppTextStyles.blackTextStyle(
                        fontWeight: kRegular,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 32),

                    Text(
                      'Interests',
                      style: AppTextStyles.blackTextStyle(
                        fontWeight: kSemiBold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: destination.features
                          .map((feature) => _buildInterestChip(feature))
                          .toList(),
                    ),
                    const SizedBox(height: 32),

                    Text(
                      'Photos',
                      style: AppTextStyles.blackTextStyle(
                        fontWeight: kSemiBold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: List.generate(
                        3,
                        (index) => Padding(
                          padding: EdgeInsets.only(right: index == 2 ? 0 : 12),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              width: 80,
                              height: 80,
                              color: AppColors.grayColor,
                              child: Image.network(
                                destination.imageUrl,
                                fit: BoxFit.cover,
                                loadingBuilder:
                                    (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Center(
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          value:
                                              loadingProgress
                                                      .expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                        .cumulativeBytesLoaded /
                                                    loadingProgress
                                                        .expectedTotalBytes!
                                              : null,
                                        ),
                                      );
                                    },
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: AppColors.lightGrayColor,
                                    child: const Icon(
                                      Icons.image_not_supported,
                                      size: 30,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'IDR ${_formatPrice(destination.price)}',
                                style: AppTextStyles.blueTextStyle(
                                  fontWeight: kSemiBold,
                                  fontSize: 20,
                                ),
                              ),
                              Text(
                                'per orang',
                                style: AppTextStyles.darkGrayTextStyle(
                                  fontWeight: kRegular,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        CustomButton(
                          label: 'Book Now',
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Booking ${destination.name}...'),
                                backgroundColor: AppColors.blueColor,
                              ),
                            );
                          },
                          width: 200,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInterestsGrid() {
    if (destination.features.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.lightGrayColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          'No features available',
          style: AppTextStyles.grayTextStyle(
            fontWeight: kRegular,
            fontSize: 14,
          ),
        ),
      );
    }

    List<Widget> rows = [];
    for (int i = 0; i < destination.features.length; i += 2) {
      rows.add(
        Row(
          children: [
            Expanded(child: _buildInterestChip(destination.features[i])),
            if (i + 1 < destination.features.length) ...[
              const SizedBox(width: 12),
              Expanded(child: _buildInterestChip(destination.features[i + 1])),
            ] else ...[
              const SizedBox(width: 12),
              const Expanded(child: SizedBox()),
            ],
          ],
        ),
      );
      if (i + 2 < destination.features.length) {
        rows.add(const SizedBox(height: 12));
      }
    }

    return Column(children: rows);
  }

  Widget _buildInterestChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        border: Border.all(color: AppColors.blueColor),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle, size: 16, color: AppColors.blueColor),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: AppTextStyles.blueTextStyle(
                fontWeight: kMedium,
                fontSize: 12,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  String _formatPrice(double price) {
    String priceStr = price.toStringAsFixed(0);
    String result = '';
    int counter = 0;

    for (int i = priceStr.length - 1; i >= 0; i--) {
      counter++;
      result = priceStr[i] + result;
      if (counter % 3 == 0 && i != 0) {
        result = '.$result';
      }
    }
    return result;
  }
}
