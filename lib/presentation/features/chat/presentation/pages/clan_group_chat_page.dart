import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/updates/presentation/widgets/messages_widget.dart';

class ClanGroupChatPage extends ConsumerStatefulWidget {
  const ClanGroupChatPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ClanGroupChatPageState();
}

class _ClanGroupChatPageState extends ConsumerState<ClanGroupChatPage> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 1,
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
