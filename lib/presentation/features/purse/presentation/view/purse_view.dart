import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_clan/constants/app_sizes.dart';
import 'package:my_clan/presentation/features/purse/presentation/components/purse_component.dart';
import 'package:my_clan/presentation/features/purse/presentation/components/transactions_component.dart';
import 'package:my_clan/theme/colors.dart';

class PurseView extends ConsumerStatefulWidget {
  const PurseView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PurseViewState();
}

class _PurseViewState extends ConsumerState<PurseView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primaryColor,
              Color(0xff00BEE3).withValues(alpha: 0.7)
            ],
          ),
        ),
        child: ListView(
          children: [
            PurseComponent(),
            gapH20,
            TransactionsComponent(),
          ],
        ),
      ),
    );
  }
}
