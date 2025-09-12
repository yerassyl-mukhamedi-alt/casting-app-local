import '../core/app_export.dart';
import '../core/auth/auth_guard.dart';
import 'package:get/get.dart';
import '../presentation/messages_screen/messages_screen.dart';
import '../presentation/registration_screen/registration_screen.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/otp_verification_screen/otp_verification_screen.dart';
import '../presentation/service_selection_screen/service_selection_screen.dart';
import '../presentation/home_screen/home_screen.dart';
import '../presentation/specialist_registration_screen/specialist_registration_screen.dart';
import '../presentation/casting_service_registration_screen/casting_service_registration_screen.dart';
import '../presentation/actor_profile_screen/actor_profile_screen.dart';
import '../presentation/casting_filter_screen/casting_filter_screen.dart';
import '../presentation/advanced_casting_filter_screen/advanced_casting_filter_screen.dart';
import '../presentation/film_production_teams_screen/film_production_teams_screen.dart';
import '../presentation/actor_browse_screen/actor_browse_screen.dart';
import '../presentation/animal_registration_screen/animal_registration_screen.dart';
import '../presentation/props_registration_screen/props_registration_screen.dart';
import '../presentation/equipment_registration_screen/equipment_registration_screen.dart';
import '../presentation/main_page_screen/main_page_screen.dart';
import '../presentation/search_results_screen/search_results_screen.dart';
import '../presentation/profile_screen/profile_screen.dart';
import '../presentation/service_detail_screen/service_detail_screen.dart';
import '../presentation/favorites_screen/favorites_screen.dart';
import '../presentation/category_detail_screen/category_detail_screen.dart';
import '../presentation/service_list_screen/service_list_screen.dart';
import '../presentation/chat_detail_screen/chat_detail_screen.dart';
import '../presentation/personal_info_screen/personal_info_screen.dart';
import '../presentation/payment_methods_screen/payment_methods_screen.dart';
import '../presentation/wallet_screen/wallet_screen.dart';

import '../presentation/messages_screen/binding/messages_binding.dart';
import '../presentation/registration_screen/binding/registration_binding.dart';
import '../presentation/login_screen/binding/login_binding.dart';
import '../presentation/otp_verification_screen/binding/otp_verification_binding.dart';
import '../presentation/service_selection_screen/binding/service_selection_binding.dart';
import '../presentation/home_screen/binding/home_binding.dart';
import '../presentation/specialist_registration_screen/binding/specialist_registration_binding.dart';
import '../presentation/casting_service_registration_screen/binding/casting_service_registration_binding.dart';
import '../presentation/actor_profile_screen/binding/actor_profile_binding.dart';
import '../presentation/casting_filter_screen/binding/casting_filter_binding.dart';
import '../presentation/advanced_casting_filter_screen/binding/advanced_casting_filter_binding.dart';
import '../presentation/film_production_teams_screen/binding/film_production_teams_binding.dart';
import '../presentation/actor_browse_screen/binding/actor_browse_binding.dart';
import '../presentation/animal_registration_screen/binding/animal_registration_binding.dart';
import '../presentation/props_registration_screen/binding/props_registration_binding.dart';
import '../presentation/equipment_registration_screen/binding/equipment_registration_binding.dart';
import '../presentation/main_page_screen/binding/main_page_binding.dart';
import '../presentation/search_results_screen/binding/search_results_binding.dart';
import '../presentation/profile_screen/binding/profile_binding.dart';
import '../presentation/service_detail_screen/binding/service_detail_binding.dart';
import '../presentation/favorites_screen/binding/favorites_binding.dart';
import '../presentation/category_detail_screen/binding/category_detail_binding.dart';
import '../presentation/service_list_screen/binding/service_list_binding.dart';
import '../presentation/chat_detail_screen/binding/chat_detail_binding.dart';
import '../presentation/personal_info_screen/binding/personal_info_binding.dart';
import '../presentation/payment_methods_screen/binding/payment_methods_binding.dart';
import '../presentation/wallet_screen/binding/wallet_binding.dart';
import '../presentation/app_navigation_screen/app_navigation_screen.dart';
import '../presentation/app_navigation_screen/binding/app_navigation_binding.dart';

// ignore_for_file: must_be_immutable
class AppRoutes {
  static const String messagesScreen = '/messages_screen';
  static const String messagesScreenInitialPage =
      '/messages_screen_initial_page';
  static const String registrationScreen = '/registration_screen';
  static const String loginScreen = '/login_screen';
  static const String otpVerificationScreen = '/otp_verification_screen';
  static const String serviceSelectionScreen = '/service_selection_screen';
  static const String homeScreen = '/home_screen';
  static const String specialistRegistrationScreen =
      '/specialist_registration_screen';
  static const String castingServiceRegistrationScreen =
      '/casting_service_registration_screen';
  static const String actorProfileScreen = '/actor_profile_screen';
  static const String castingFilterScreen = '/casting_filter_screen';
  static const String advancedCastingFilterScreen =
      '/advanced_casting_filter_screen';
  static const String filmProductionTeamsScreen =
      '/film_production_teams_screen';
  static const String actorBrowseScreen = '/actor_browse_screen';
  static const String animalRegistrationScreen = '/animal_registration_screen';
  static const String propsRegistrationScreen = '/props_registration_screen';
  static const String equipmentRegistrationScreen =
      '/equipment_registration_screen';
  static const String mainPageScreen = '/main_page_screen';
  static const String searchResultsScreen = '/search_results_screen';
  static const String profileScreen = '/profile_screen';
  static const String serviceDetailScreen = '/service_detail_screen';
  static const String favoritesScreen = '/favorites_screen';
  static const String categoryDetailScreen = '/category_detail_screen';
  static const String serviceListScreen = '/service_list_screen';
  static const String chatDetailScreen = '/chat_detail_screen';
  static const String personalInfoScreen = '/personal_info_screen';
  static const String paymentMethodsScreen = '/payment_methods_screen';
  static const String walletScreen = '/wallet_screen';

  static const String appNavigationScreen = '/app_navigation_screen';
  static const String initialRoute = '/initialRoute';

  // Get initial route based on authentication
  static String getInitialRoute() {
    return AuthGuard.isAuthenticated() ? homeScreen : loginScreen;
  }

  static List<GetPage> pages = [
    GetPage(
      name: messagesScreen,
      page: () => MessagesScreen(),
      bindings: [MessagesBinding()],
    ),
    GetPage(
      name: registrationScreen,
      page: () => RegistrationScreen(),
      bindings: [RegistrationBinding()],
    ),
    GetPage(
      name: loginScreen,
      page: () => LoginScreen(),
      bindings: [LoginBinding()],
    ),
    GetPage(
      name: otpVerificationScreen,
      page: () => OtpVerificationScreen(),
      bindings: [OtpVerificationBinding()],
    ),
    GetPage(
      name: serviceSelectionScreen,
      page: () => ServiceSelectionScreen(),
      bindings: [ServiceSelectionBinding()],
    ),
    GetPage(
      name: homeScreen,
      page: () => HomeScreen(),
      bindings: [HomeBinding()],
    ),
    GetPage(
      name: specialistRegistrationScreen,
      page: () => SpecialistRegistrationScreen(),
      bindings: [SpecialistRegistrationBinding()],
    ),
    GetPage(
      name: castingServiceRegistrationScreen,
      page: () => CastingServiceRegistrationScreen(),
      bindings: [CastingServiceRegistrationBinding()],
    ),
    GetPage(
      name: actorProfileScreen,
      page: () => ActorProfileScreen(),
      bindings: [ActorProfileBinding()],
    ),
    GetPage(
      name: castingFilterScreen,
      page: () => CastingFilterScreen(),
      bindings: [CastingFilterBinding()],
    ),
    GetPage(
      name: advancedCastingFilterScreen,
      page: () => AdvancedCastingFilterScreen(),
      bindings: [AdvancedCastingFilterBinding()],
    ),
    GetPage(
      name: filmProductionTeamsScreen,
      page: () => FilmProductionTeamsScreen(),
      bindings: [FilmProductionTeamsBinding()],
    ),
    GetPage(
      name: actorBrowseScreen,
      page: () => ActorBrowseScreen(),
      bindings: [ActorBrowseBinding()],
    ),
    GetPage(
      name: animalRegistrationScreen,
      page: () => AnimalRegistrationScreen(),
      bindings: [AnimalRegistrationBinding()],
    ),
    GetPage(
      name: propsRegistrationScreen,
      page: () => PropsRegistrationScreen(),
      bindings: [PropsRegistrationBinding()],
    ),
    GetPage(
      name: equipmentRegistrationScreen,
      page: () => EquipmentRegistrationScreen(),
      bindings: [EquipmentRegistrationBinding()],
    ),
    GetPage(
      name: mainPageScreen,
      page: () => MainPageScreen(),
      bindings: [MainPageBinding()],
    ),
    GetPage(
      name: searchResultsScreen,
      page: () => SearchResultsScreen(),
      bindings: [SearchResultsBinding()],
    ),
    GetPage(
      name: profileScreen,
      page: () => ProfileScreen(),
      bindings: [ProfileBinding()],
    ),
    GetPage(
      name: serviceDetailScreen,
      page: () => ServiceDetailScreen(),
      bindings: [ServiceDetailBinding()],
    ),
    GetPage(
      name: favoritesScreen,
      page: () => FavoritesScreen(),
      bindings: [FavoritesBinding()],
    ),
    GetPage(
      name: categoryDetailScreen,
      page: () => CategoryDetailScreen(),
      bindings: [CategoryDetailBinding()],
    ),
    GetPage(
      name: serviceListScreen,
      page: () => ServiceListScreen(),
      bindings: [ServiceListBinding()],
    ),
    GetPage(
      name: chatDetailScreen,
      page: () => ChatDetailScreen(),
      bindings: [ChatDetailBinding()],
    ),
    GetPage(
      name: personalInfoScreen,
      page: () => PersonalInfoScreen(),
      bindings: [PersonalInfoBinding()],
    ),
    GetPage(
      name: paymentMethodsScreen,
      page: () => PaymentMethodsScreen(),
      bindings: [PaymentMethodsBinding()],
    ),
    GetPage(
      name: walletScreen,
      page: () => WalletScreen(),
      bindings: [WalletBinding()],
    ),
    GetPage(
      name: appNavigationScreen,
      page: () => AppNavigationScreen(),
      bindings: [AppNavigationBinding()],
    ),
    GetPage(
      name: initialRoute,
      page: () => AuthGuard.isAuthenticated() ? HomeScreen() : LoginScreen(),
      bindings: AuthGuard.isAuthenticated() ? [HomeBinding()] : [LoginBinding()],
    ),
  ];
}
