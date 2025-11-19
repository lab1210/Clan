import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/exceptions/overlay_extension.dart';
import 'package:my_clan/presentation/features/clan/presentation/notifier/get_my_clan_list_notifier.dart';
import 'package:my_clan/presentation/features/clan/presentation/notifier/start_clan_notifier.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/end_clan_confirmation_bottpm_sheet.dart';
import 'package:my_clan/presentation/general_widgets/custom_icon_button.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';
import 'package:my_clan/utils/enums.dart';

class ClanOptionsWidget extends ConsumerStatefulWidget {
  const ClanOptionsWidget({super.key, required this.clanId});
  final String clanId;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ClanOptionsWidgetState();
}

class _ClanOptionsWidgetState extends ConsumerState<ClanOptionsWidget> {
  @override
  Widget build(BuildContext context) {
    final isLoading =
        ref.watch(startClanNotifier.select((v) => v.state.isLoading));
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset('assets/icons/clan_options.svg'),
          gapH8,
          Text('What would you like to do?').textxlSemibold.foregroundColor(
                AppColors.primaryColor,
              ),
          gapH24,
          CustomIconButton(
            icon: 'assets/icons/start_clan.svg',
            text: 'Start Clan',
            isLoading: isLoading,
            backgroundColor: AppColors.kLightBlue25,
            onPressed: () {
              ref.read(startClanNotifier.notifier).startClan(
                  clanId: widget.clanId,
                  onError: (error) {
                    context.showError(message: error);
                  },
                  onSuccess: (message) {
                    Navigator.pop(context);
                    context.showSuccess(message: message);
                    ref.read(getMyClanListNotifier.notifier).getMyClanList();
                  });
            },
            textColor: AppColors.primaryColor,
          ),
          gapH8,
          CustomIconButton(
            icon: 'assets/icons/cancel.svg',
            text: 'End Clan',
            backgroundColor: AppColors.kError,
            onPressed: () {
              Navigator.pop(context);
              showModalBottomSheet(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                    topRight: Radius.circular(32),
                    topLeft: Radius.circular(32),
                  )),
                  context: context,
                  builder: (_) {
                    return EndClanConfirmationWidget(
                      clanId: widget.clanId,
                    );
                  });
            },
            textColor: AppColors.kWhite,
          ),
        ],
      ),
    );
  }
}
