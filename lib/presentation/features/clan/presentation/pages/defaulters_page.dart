import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/clan/presentation/widgets/clan_members_payment_widget.dart';

class DefaultersPage extends ConsumerStatefulWidget {
  const DefaultersPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _DefaultersPageState();
}

class _DefaultersPageState extends ConsumerState<DefaultersPage> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: 5,
        itemBuilder: (_, index) {
          return Column(
            children: [
              ClanMembersPaymentWidget(),
              gapH8,
            ],
          );
        });
  }
}
