import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/notification/presentation/widget/notification_widget.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/theme/theme.dart';

class NotificationView extends ConsumerStatefulWidget {
  const NotificationView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _NotificationViewState();
}

class _NotificationViewState extends ConsumerState<NotificationView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Notification'),
      body: SafeArea(
          child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: ListView.builder(
                  itemCount: 7,
                  itemBuilder: (_, index) {
                    return Column(
                      children: [
                        NotificationWidget(),
                        gapH8,
                        if (index < 7 - 1)
                          Divider(
                            color: AppColors.gray300,
                          ),
                      ],
                    );
                  }))),
    );
  }
}
