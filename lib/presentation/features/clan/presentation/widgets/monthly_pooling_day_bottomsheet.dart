import 'package:flutter/widgets.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/theme/colors.dart';
import 'package:my_clan/theme/custom_theme.dart';

// ignore: must_be_immutable
class MonthlyPoolingDayBottomsheet extends StatefulWidget {
  MonthlyPoolingDayBottomsheet(
      {super.key,
      required this.selectedPoolingDay,
      required this.onPoolingDaySelected});
  String? selectedPoolingDay;
  final Function(String) onPoolingDaySelected;

  @override
  State<MonthlyPoolingDayBottomsheet> createState() =>
      _MonthlyPoolingDayBottomsheetState();
}

class _MonthlyPoolingDayBottomsheetState
    extends State<MonthlyPoolingDayBottomsheet> {
  int? selectedIndex;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20),
      height: MediaQuery.sizeOf(context).height * 0.3,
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
                children: List.generate(_monthlyPoolingDayList.length, (index) {
                  final data = _monthlyPoolingDayList[index];
                  final isSelected = selectedIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                        widget.selectedPoolingDay = data;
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
                        data,
                      ).textsmSemibold.foregroundColor(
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

final List<String> _monthlyPoolingDayList = [
  '1',
  '2',
  '3',
  '4',
  '5',
  '6',
  '7',
  '8',
  '9',
  '10',
  '11',
  '12',
  '13',
  '14',
  '15',
  '16',
  '17',
  '18',
  '19',
  '20',
  '21',
  '22',
  '23',
  '24',
  '25',
  '26',
  '27',
  '28',
  '29',
  '30',
  '31',
];
