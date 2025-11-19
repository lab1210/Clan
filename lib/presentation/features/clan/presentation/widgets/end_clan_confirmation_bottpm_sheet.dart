import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/exceptions/overlay_extension.dart';
import 'package:my_clan/presentation/features/clan/presentation/notifier/end_clan_notifier.dart';
import 'package:my_clan/presentation/features/clan/presentation/notifier/get_my_clan_list_notifier.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/successful_clan_end.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

class EndClanConfirmationWidget extends ConsumerStatefulWidget {
  const EndClanConfirmationWidget({
    super.key,
    required this.clanId,
  });
  final String clanId;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _EndClanConfirmationWidgetState();
}

class _EndClanConfirmationWidgetState
    extends ConsumerState<EndClanConfirmationWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset('assets/icons/information.svg'),
          gapH8,
          Text('Are you sure?').textxlSemibold.foregroundColor(
                AppColors.primaryColor,
              ),
          gapH24,
          CustomAppButton(
            text: 'Yes',
            backgroundColor: AppColors.kLightBlue25,
            onPressed: () {
              ref.read(endClanNotifier.notifier).endClan(
                  clanId: widget.clanId,
                  onError: (error) {
                    context.showError(message: error);
                  },
                  onSuccess: (message) {
                    context.showSuccess(message: message);
                    //  if (mounted && currentContext.mounted) {
                    showModalBottomSheet(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                          topRight: Radius.circular(32),
                          topLeft: Radius.circular(32),
                        )),
                        context: context,
                        builder: (_) {
                          return SuccessfulClanEndWidget();
                        });
                    ref.read(getMyClanListNotifier.notifier).getMyClanList();
                    // }
                  });
            },
            textColor: AppColors.primaryColor,
          ),
          gapH8,
          CustomAppButton(
            text: 'Cancel',
            backgroundColor: AppColors.kError,
            onPressed: () {
              Navigator.pop(context);
            },
            textColor: AppColors.kWhite,
          ),
        ],
      ),
    );
  }
}
