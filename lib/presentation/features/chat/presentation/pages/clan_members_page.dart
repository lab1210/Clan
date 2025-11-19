import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/updates/presentation/widgets/messages_widget.dart';

class ClanMembersPage extends ConsumerStatefulWidget {
  const ClanMembersPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ClanMembersPageState();
}

class _ClanMembersPageState extends ConsumerState<ClanMembersPage> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 4,
      itemBuilder: (context, index) {
        return Column(
          children: [
            MessagesWidget(),
            gapH16,
          ],
        );
      },
    );
  }
}
