import 'package:flutter/widgets.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

// ignore: must_be_immutable
class WeeklyPoolingDayBottomsheet extends StatefulWidget {
  WeeklyPoolingDayBottomsheet(
      {super.key,
      required this.selectedPoolingDay,
      required this.onPoolingDaySelected});
  String? selectedPoolingDay;
  final Function(String) onPoolingDaySelected;

  @override
  State<WeeklyPoolingDayBottomsheet> createState() =>
      _WeeklyPoolingDayBottomsheetState();
}

class _WeeklyPoolingDayBottomsheetState
    extends State<WeeklyPoolingDayBottomsheet> {
  int? selectedIndex;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20),
      height: MediaQuery.sizeOf(context).height * 0.2,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(32),
          topLeft: Radius.circular(32),
        ),
      ),
      child: Column(
        children: [
          Text('Select Pooling Day'),
          gapH12,
          Container(
            padding: EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 16,
            ),
            decoration: BoxDecoration(
              color: AppColors.kWhite,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Wrap(
                alignment: WrapAlignment.start,
                runSpacing: 0.6,
                children: List.generate(_weeklyPoolingDayList.length, (index) {
                  final data = _weeklyPoolingDayList[index];
                  final isSelected = selectedIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                        widget.selectedPoolingDay = data['id'];
                      });
                      widget.onPoolingDaySelected(
                          widget.selectedPoolingDay.toString());
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primaryColor
                            : AppColors.kWhite,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        data['value'],
                      ).textxsSemibold.foregroundColor(
                            isSelected
                                ? AppColors.kWhite
                                : AppColors.primaryColor,
                          ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

final List<Map<String, dynamic>> _weeklyPoolingDayList = [
  {'id': '1', 'value': 'Mon'},
  {'id': '2', 'value': 'Tue'},
  {'id': '3', 'value': 'Wed'},
  {'id': '4', 'value': 'Thur'},
  {'id': '5', 'value': 'Fri'},
  {'id': '6', 'value': 'Sat'},
  {'id': '7', 'value': 'Sun'},
];
