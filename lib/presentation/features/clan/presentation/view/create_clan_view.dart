import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/exceptions/overlay_extension.dart';
import 'package:my_clan/navigation/app_router.dart';
import 'package:my_clan/presentation/features/clan/data/model/create_clan_request.dart';
import 'package:my_clan/presentation/features/clan/data/model/get_clan_list_type_response.dart';
import 'package:my_clan/presentation/features/clan/presentation/notifier/create_clan_notifier.dart';
import 'package:my_clan/presentation/features/clan/presentation/notifier/get_clan_list_type_notifier.dart';
import 'package:my_clan/presentation/features/clan/presentation/notifier/get_my_clan_list_notifier.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/monthly_pooling_day_bottomsheet.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/weekly_pooling_day_bottomsheet.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_bar.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_button.dart';
import 'package:my_clan/presentation/general_widgets/custom_app_dropdown.dart';
import 'package:my_clan/presentation/general_widgets/custom_text_field.dart';
import 'package:my_clan/services/data_storage.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';
import 'package:my_clan/utils/enums.dart';

class CreateClanView extends ConsumerStatefulWidget {
  const CreateClanView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CreateClanViewState();
}

class _CreateClanViewState extends ConsumerState<CreateClanView> {
  final ValueNotifier<bool> _isEnabled = ValueNotifier(false);

  late TextEditingController _stakeController;
  late TextEditingController _clanNameController;
  final SecureStorageService _secureStorageService = SecureStorageService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(getClanListTypeNotifier.notifier).getClanListType();
    });

    _stakeController = TextEditingController()..addListener(_validateInput);

    _clanNameController = TextEditingController()..addListener(_validateInput);
  }

  void _validateInput() {
    _isEnabled.value =
        _stakeController.text.isNotEmpty && _clanNameController.text.isNotEmpty;
  }

  @override
  void dispose() {
    _stakeController.dispose();
    _clanNameController.dispose();

    super.dispose();
  }

  // DateTime? _selectedDate;

  // _showDatePicker(BuildContext context) async {
  //   final DateTime? pickedDate = await AppTools.selectDate(
  //       context: context, selectedDate: _selectedDate);

  //   if (pickedDate != null && pickedDate != _selectedDate) {
  //     setState(() {
  //       _selectedDate = pickedDate;
  //     });
  //   }
  // }

  String? _selectedClanType;
  String? _selectedClanCode;
  String? _selectedPoolingDay;
  void _onPoolingDaySelected(String selectedPoolingDay) {
    setState(() {
      _selectedPoolingDay = selectedPoolingDay;
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final clanListType =
        ref.watch(getClanListTypeNotifier.select((v) => v.data ?? []));
    final isLoading =
        ref.watch(createClanNotifier.select((v) => v.state.isLoading));
    return Scaffold(
      appBar: CustomAppBar(title: 'Create Clan'),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 31,
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomTextField(
                controller: _clanNameController,
                labelText: 'Clan Name',
                hintText: 'Enter clan name',
              ),
              gapH24,
              CustomTextField(
                controller: _stakeController,
                labelText: 'Stake',
                hintText: 'N30,000',
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
              ),
              gapH24,
              CustomDropdown(
                value: _selectedClanType,
                hintText: 'Select Clan type',
                label: 'Clan Type',
                items: clanListType
                    .where(
                        (e) => thriftTitleToClanType.containsKey(e.thriftTitle))
                    .map(
                      (e) => DropdownMenuItem(
                        value: thriftTitleToClanType[e.thriftTitle],
                        child: Text(thriftTitleToClanType[e.thriftTitle] ?? '')
                            .textmdRegular
                            .foregroundColor(AppColors.kGray700),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedClanType = value;
                    _selectedPoolingDay = '';
                    String? originalThriftTitle = thriftTitleToClanType.entries
                        .firstWhere(
                          (entry) => entry.value == value,
                          orElse: () => const MapEntry('', ''),
                        )
                        .key;

                    // Now find the clan data using the original thriftTitle
                    if (originalThriftTitle.isNotEmpty) {
                      ThriftData? foundClan =
                          clanListType.cast<ThriftData?>().firstWhere(
                                (clan) =>
                                    clan?.thriftTitle == originalThriftTitle,
                                orElse: () => null,
                              );

                      _selectedClanCode = foundClan?.thriftCode;
                    } else {
                      _selectedClanCode = null;
                    }
                  });
                },
              ),
              if (_selectedClanType != null)
                Column(
                  children: [
                    gapH24,
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          SvgPicture.asset('assets/icons/info_circle.svg'),
                          gapW8,
                          Text(getClanType(_selectedClanType))
                              .textmdSemibold
                              .foregroundColor(AppColors.kWhite)
                        ],
                      ),
                    ),
                  ],
                ),
              gapH24,
              // CustomDatePicker(
              //   onTap: () {
              //     _showDatePicker(context);
              //   },
              //   title: 'Pooling Day',
              //   date:
              //       AppTools.formatSelectDate(_selectedDate ?? DateTime.now()),
              // ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Pooling Day').textmdMedium.foregroundColor(
                      AppColors.kGrey700,
                    ),
              ),
              gapH8,
              GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                      backgroundColor: AppColors.kWhite,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(32),
                          topLeft: Radius.circular(32),
                        ),
                      ),
                      context: context,
                      builder: (_) {
                        return _selectedClanType == 'Clan Weekly'
                            ? WeeklyPoolingDayBottomsheet(
                                onPoolingDaySelected: _onPoolingDaySelected,
                                selectedPoolingDay: _selectedPoolingDay ?? '',
                              )
                            : MonthlyPoolingDayBottomsheet(
                                onPoolingDaySelected: _onPoolingDaySelected,
                                selectedPoolingDay: _selectedPoolingDay ?? '',
                              );
                      });
                },
                child: Container(
                  height: MediaQuery.sizeOf(context).height * 0.057,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      width: 1.5,
                      color: AppColors.kGrey,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _selectedPoolingDay != null
                          ? Row(
                              children: [
                                Text('Day: $_selectedPoolingDay')
                                    .textxsSemibold
                                    .foregroundColor(AppColors.kDark),
                              ],
                            )
                          : Text('Select')
                              .textxsSemibold
                              .foregroundColor(AppColors.kHintText),
                      SvgPicture.asset('assets/icons/calendar.svg'),
                    ],
                  ),
                ),
              ),

              gapH104,
              gapH32,
              ValueListenableBuilder(
                  valueListenable: _isEnabled,
                  builder: (context, r, c) {
                    return CustomAppButton(
                      isEnabled: r,
                      isLoading: isLoading,
                      text: 'Create Clan',
                      onPressed: () {
                        _createClan();
                      },
                      textColor: AppColors.kWhite,
                    );
                  }),
            ],
          ),
        ),
      )),
    );
  }

  void _createClan() async {
    final userId = await _secureStorageService.readUserId();

    final data = CreateClanRequest(
        cycleCode: _selectedClanType == 'Clan Weekly' ? '101' : '102',
        thriftCode: _selectedClanCode ?? '',
        userId: userId ?? '',
        thriftName: _clanNameController.text.trim(),
        thriftContributionAmounts: _stakeController.text.trim(),
        thriftTotalContributors: '',
        startDate: '',
        endDate: _selectedPoolingDay.toString(),
        frequency: '');

    ref.read(createClanNotifier.notifier).createClan(
        request: data,
        onError: (error) {
          context.showError(message: error);
        },
        onSuccess: (message, clanId) {
          context.showSuccess(message: message);
          context.pushNamed(AppRoutes.successClanCreation.name, extra: {
            'clanId': clanId,
            'clanName': _clanNameController.text.trim()
          });
          ref.read(getMyClanListNotifier.notifier).getMyClanList();
        });
  }
}

String getClanType(clanType) {
  switch (clanType) {
    case 'Clan Weekly':
      return 'Accepts 2- 6 members';
    case 'Clan Monthly':
      return 'Accepts 2- 12 members';
    case 'Clan Project':
      return 'Accepts up to 100 peoople';

    default:
      return '';
  }
}

Map<String, String> thriftTitleToClanType = {
  'MINI CLAN': 'Clan Weekly',
  'MAXI CLAN': 'Clan Monthly',
  'LINEAR': 'Clan Project',
};
