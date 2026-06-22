import 'package:flutter/material.dart';

import '../../../core/utils/greeting_utils.dart';
import '../../../core/widgets/custom_padding.dart';

class CustomProfileHeader extends StatelessWidget {
  const CustomProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomPadding(
        vertical: 0,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                GestureDetector(
                  onTap: () {
                    // context.pushNamed(AppRoutesName.profileScreenRoute);
                  },
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: const BoxDecoration(shape: BoxShape.circle),
                    child: ClipOval(
                      child: Image.asset('assets/pp.jpg', fit: BoxFit.cover),
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(GreetingUtils.getGreeting()),
                    Text(
                      'Nishan Pradhan',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            GestureDetector(
              onTap: () {
                // context.pushNamed(AppRoutesName.dailyRewardScreenRoute);
              },
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.notifications, size: 26),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
