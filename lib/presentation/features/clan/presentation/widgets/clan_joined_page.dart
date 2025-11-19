import 'package:flutter/material.dart';
import 'package:my_clan/constants/app_sizes.dart';

class ClanJoinedPage extends StatelessWidget {
  const ClanJoinedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: 2,
        itemBuilder: (_, index) {
          return Column(
            children: [
              //  ClanWidget(),
              gapH16,
            ],
          );
        });
  }
}
