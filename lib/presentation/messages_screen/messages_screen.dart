import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/common_bottom_navigation.dart';
import '../actor_browse_screen/actor_browse_screen.dart';
import '../film_production_teams_screen/film_production_teams_screen.dart';
import '../home_screen/home_screen.dart';
import './controller/messages_controller.dart';
import './messages_screen_initial_page.dart';

class MessagesScreen extends GetWidget<MessagesController> {
  MessagesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Navigator(
          key: Get.nestedKey(1),
          initialRoute: AppRoutes.messagesScreenInitialPage,
          onGenerateRoute: (routeSetting) => GetPageRoute(
            page: () => getCurrentPage(routeSetting.name!),
            transition: Transition.noTransition,
          ),
        ),
        bottomNavigationBar: CommonBottomNavigation.buildBottomNavigation(selectedIndex: 3),
      ),
    );
  }


  Widget getCurrentPage(String currentRoute) {
    switch (currentRoute) {
      case AppRoutes.messagesScreenInitialPage:
        return MessagesScreenInitialPage();
      case AppRoutes.homeScreen:
        return HomeScreen();
      case AppRoutes.actorBrowseScreen:
        return ActorBrowseScreen();
      case AppRoutes.castingFilterScreen:
        return Container(); // Modified: Replaced undefined CastingFilterScreen with Container
      case AppRoutes.filmProductionTeamsScreen:
        return FilmProductionTeamsScreen();
      default:
        return Container();
    }
  }
}
