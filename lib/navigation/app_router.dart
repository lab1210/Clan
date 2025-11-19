import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:my_clan/presentation/features/add_funds/presentation/views/add_funds_view.dart';
import 'package:my_clan/presentation/features/add_funds/presentation/views/pay_with_card_view.dart';
import 'package:my_clan/presentation/features/add_funds/presentation/views/pay_wtih_cash_view.dart';
import 'package:my_clan/presentation/features/auth/presentation/view/forgot_password_screen.dart';
import 'package:my_clan/presentation/features/auth/presentation/view/login_screen.dart';
import 'package:my_clan/presentation/features/auth/presentation/view/sign_up_view.dart';
import 'package:my_clan/presentation/features/chat/presentation/view/chat_view.dart';
import 'package:my_clan/presentation/features/clan/data/model/get_my_clan_list_response.dart';
import 'package:my_clan/presentation/features/clan/presentation/view/clan_details_view.dart';
import 'package:my_clan/presentation/features/clan/presentation/view/create_clan_view.dart';
import 'package:my_clan/presentation/features/clan/presentation/view/invite_friends_view.dart';
import 'package:my_clan/presentation/features/clan/presentation/view/invite_nonclan_friend.dart';
import 'package:my_clan/presentation/features/clan/presentation/view/successful_clan_creation_view.dart';
import 'package:my_clan/presentation/features/dashboard/dashboard.dart';
import 'package:my_clan/presentation/features/fund_purse/presentation/view/fund_purse_view.dart';
import 'package:my_clan/presentation/features/fund_purse/presentation/view/fund_with_card_view.dart';
import 'package:my_clan/presentation/features/notification/presentation/view/notification_view.dart';
import 'package:my_clan/presentation/features/onboarding/onboarding_view.dart';
import 'package:my_clan/presentation/features/onboarding/splash_screen.dart';
import 'package:my_clan/presentation/features/settings/presentation/view/settings_view.dart';
import 'package:my_clan/presentation/features/withdraw/presentation/view/withdraw_view.dart';

enum AppRoutes {
  splashScreen,
  onboardingScreen,
  registrationScreen,
  loginScreen,
  verifyOtpScreen,
  setPinScreen,
  forgotPasswordScreen,
  changePasswordScreen,
  dashboard,
  createClan,
  addFunds,
  notification,
  successClanCreation,
  inviteFriends,
  inviteNonClanFriends,
  chatView,
  payWithCard,
  payWithCash,
  clanDetails,
  withdrawView,
  settingsView,
  fundPurse,
  fundWithCardView,
}

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(initialLocation: '/splash-screen', routes: [
    GoRoute(
      path: '/splash-screen',
      name: AppRoutes.splashScreen.name,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding-screen',
      name: AppRoutes.onboardingScreen.name,
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/registration-screen',
      name: AppRoutes.registrationScreen.name,
      builder: (context, state) => const RegistrationScreen(),
    ),
    GoRoute(
      path: '/login-screen',
      name: AppRoutes.loginScreen.name,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/forgot-password-screen',
      name: AppRoutes.forgotPasswordScreen.name,
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    // GoRoute(
    //   path: '/change-password-screen',
    //   name: AppRoutes.changePasswordScreen.name,
    //   builder: (context, state) => const ChangePasswordScreen(),
    // ),
    GoRoute(
      path: '/dashboard',
      name: AppRoutes.dashboard.name,
      builder: (context, state) => const DashBoard(),
    ),
    GoRoute(
      path: '/createClan',
      name: AppRoutes.createClan.name,
      builder: (context, state) => const CreateClanView(),
    ),

    GoRoute(
      path: '/addFunds',
      name: AppRoutes.addFunds.name,
      builder: (context, state) => const AddFundsView(),
    ),
    GoRoute(
      path: '/notification',
      name: AppRoutes.notification.name,
      builder: (context, state) => const NotificationView(),
    ),

    GoRoute(
        path: '/successClanCreation',
        name: AppRoutes.successClanCreation.name,
        builder: (context, state) {
          final Map<String, dynamic> extras =
              state.extra as Map<String, dynamic>? ?? {};

          final String clanId = (extras['clanId']) as String? ?? 'N/A';
          final String clanName = (extras['clanName']) as String? ?? 'N/A';
          return SuccessfulClanCreationView(
            clanId: clanId,
            clanName: clanName,
          );
        }),
    GoRoute(
        path: '/inviteFriends',
        name: AppRoutes.inviteFriends.name,
        builder: (context, state) {
          final Map<String, dynamic> extras =
              state.extra as Map<String, dynamic>? ?? {};
          final String clanId = (extras['clanId']) as String? ?? 'N/A';
          return InviteFriendsView(
            clanId: clanId,
          );
        }),
    GoRoute(
      path: '/inviteNonClanFriends',
      name: AppRoutes.inviteNonClanFriends.name,
      builder: (context, state) => const InviteNonclanFriend(),
    ),
    GoRoute(
      path: '/chatView',
      name: AppRoutes.chatView.name,
      builder: (context, state) => const ChatView(),
    ),

    GoRoute(
      path: '/payWithCard',
      name: AppRoutes.payWithCard.name,
      builder: (context, state) => const PayWithCardView(),
    ),
    GoRoute(
      path: '/payWithCash',
      name: AppRoutes.payWithCash.name,
      builder: (context, state) => const PayWithCashView(),
    ),
    GoRoute(
        path: '/clanDetails',
        name: AppRoutes.clanDetails.name,
        builder: (context, state) {
          final Map<String, dynamic> extras =
              state.extra as Map<String, dynamic>? ?? {};
          final MyClanListData clanData = extras['clanData'];
          return ClanDetailsView(
            myClanListData: clanData,
          );
        }),

    GoRoute(
      path: '/withdrawView',
      name: AppRoutes.withdrawView.name,
      builder: (context, state) => const WithdrawView(),
    ),

    GoRoute(
      path: '/settingsView',
      name: AppRoutes.settingsView.name,
      builder: (context, state) => const SettingsView(),
    ),

    GoRoute(
      path: '/fundPurseView',
      name: AppRoutes.fundPurse.name,
      builder: (context, state) => const FundPurseView(),
    ),
    GoRoute(
      path: '/fundWithCardView',
      name: AppRoutes.fundWithCardView.name,
      builder: (context, state) => const FundWithCardView(),
    ),
  ]);
});
