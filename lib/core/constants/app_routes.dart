import 'package:fanzaty/features/presentation/screens/bottom_bar/bottom_bar.dart';
import 'package:fanzaty/features/presentation/screens/bottom_bar/duels/one_to_one_screen.dart';
import 'package:fanzaty/features/presentation/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/data/repository/auth_repository.dart';
import '../../features/domain/auth_bloc/auth_bloc.dart';
import '../../features/presentation/screens/auth/login_screen.dart';
import '../../features/presentation/screens/auth/sign_up.dart';

class AppRoutes {
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    final args = settings.arguments as Map<String, dynamic>?;

    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case '/signup':
        return MaterialPageRoute(
          builder: (_) => SignupScreen(referralCode: args?['referralCode']),
        );

      case '/login':
        return MaterialPageRoute(
          builder: (_) => LoginScreen(),
        );



    // case '/tournament':
      //   return MaterialPageRoute(
      //     builder: (_) => DetailsScreen(TournamentId: args?['Turnamentid']),
      //   );
      //
      // case '/global-chat':
      //   if (args != null && args['chatUserId'] != null) {
      //     return MaterialPageRoute(
      //       builder: (_) => ChatScreen(chatUserId: args['chatUserId']),
      //     );
      //   } else {
      //     return MaterialPageRoute(
      //       builder: (_) => const Scaffold(
      //         body: Center(child: Text('❌ Invalid or missing chat data')),
      //       ),
      //     );
      //   }
      //
      // case '/group-chat':
      //   if (args != null && args['groupId'] != null) {
      //     return MaterialPageRoute(
      //       builder: (_) => DetailsScreen(
      //         TournamentId: args['groupId'],
      //         openChatTab: true,
      //       ),
      //     );
      //   }
      //   break;
      //
      // case '/score-submission':
      //   if (args != null && args['groupId'] != null) {
      //     return MaterialPageRoute(
      //       builder: (_) => DetailsScreen(
      //         TournamentId: args['groupId'],
      //         opponentChatTab: true,
      //       ),
      //     );
      //   }
      //   break;

      case '/one-vs-one':
        BottomBarController().setPage(0, OneToOneScreen());
        break;

      // case '/tournament-chat':
      //   final tournamentId = args?['tournamentId'] ?? args?['groupId'];
      //   if (tournamentId != null) {
      //     return MaterialPageRoute(
      //       builder: (_) => DetailsScreen(
      //         TournamentId: tournamentId,
      //         opponentChatTab: true,
      //       ),
      //     );
      //   }
      //   break;
      //
      // case '/user-team':
      //   final teamId = args?['teamId'] ?? '';
      //   return MaterialPageRoute(
      //     builder: (_) => Game_TeamsScreen(Teamid: teamId),
      //   );
      //
      // case '/team-joining-request':
      //   return CupertinoPageRoute(
      //     builder: (_) => Team_request_Screen(),
      //   );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('⚠️ Unknown Route')),
          ),
        );
    }
    return null;
  }
}
