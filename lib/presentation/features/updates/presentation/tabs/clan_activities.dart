import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/updates/presentation/widgets/clan_activities_widget.dart';

class ClanActivities extends ConsumerStatefulWidget {
  const ClanActivities({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ClanActivitiesState();
}

class _ClanActivitiesState extends ConsumerState<ClanActivities> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 4,
      itemBuilder: (context, index) {
        return Column(
          children: [
            ClanActivitiesWidget(),
            gapH16,
          ],
        );
      },
    );
  }
}
