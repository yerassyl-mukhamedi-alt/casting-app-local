import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../models/actor_card_model.dart';

class ActorBrowseController extends GetxController {
  late TextEditingController searchController;

  RxList<ActorCardModel> actors = <ActorCardModel>[].obs;
  RxString searchQuery = ''.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    searchController = TextEditingController();
    loadActors();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  void loadActors() {
    actors.value = [
      ActorCardModel(
          id: '1'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          imagePath: ImageConstant.imgMask.obs,
          isFavorite: false.obs),
      ActorCardModel(
          id: '2'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          imagePath: ImageConstant.imgMask.obs,
          isFavorite: false.obs),
      ActorCardModel(
          id: '3'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          imagePath: ImageConstant.imgMask.obs,
          isFavorite: false.obs),
      ActorCardModel(
          id: '4'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          imagePath: ImageConstant.imgMask.obs,
          isFavorite: false.obs),
      ActorCardModel(
          id: '5'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          imagePath: ImageConstant.imgMask.obs,
          isFavorite: false.obs),
      ActorCardModel(
          id: '6'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          imagePath: ImageConstant.imgMask.obs,
          isFavorite: false.obs),
      ActorCardModel(
          id: '7'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          imagePath: ImageConstant.imgMask.obs,
          isFavorite: false.obs),
      ActorCardModel(
          id: '8'.obs,
          name: 'Пример Примеров'.obs,
          price: 'от 3 000 000 тенге'.obs,
          experience: 'Опыт: 4 года'.obs,
          location: 'Алматы / Киноактёр'.obs,
          rating: '3.4'.obs,
          reviews: '( 11.3K Reviews )'.obs,
          imagePath: ImageConstant.imgMask.obs,
          isFavorite: false.obs),
    ];
  }

  void onSearchChanged(String query) {
    searchQuery.value = query;
    // Implement search logic here
  }

  void onActorCardTap(ActorCardModel actor) {
    Get.toNamed(AppRoutes.actorProfileScreen);
  }

  void onFavoriteTap(ActorCardModel actor) {
    actor.isFavorite!.value = !(actor.isFavorite!.value ?? false);
  }

  void onShowMoreTap() {
    // Implement load more functionality
    print('Show more actors');
  }
}
