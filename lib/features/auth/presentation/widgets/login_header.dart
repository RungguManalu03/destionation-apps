import 'package:flutter/material.dart';
import '../../../../config/theme/app_text_styles.dart';
import '../../../../config/theme/app_colors.dart';
import '../../../../shared/utils/responsive_helper.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    final headerWidget = Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          'Sign Up',
          style: AppTextStyles.grayTextStyle(
            fontWeight: kRegular,
            fontSize: isMobile ? 14 : 16,
          ),
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
        ),
        const SizedBox(height: 16),
        Text(
          'Join us and get\nyour next journey',
          style: AppTextStyles.blackTextStyle(
            fontWeight: kBold,
            fontSize: isMobile ? 24 : 32,
          ),
          maxLines: 2,
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
        ),
      ],
    );

    if (isMobile) {
      return Center(child: headerWidget);
    }

    return headerWidget;
  }
}
