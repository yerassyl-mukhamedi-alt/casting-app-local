import '../../../core/app_export.dart';
import '../models/actor_profile_model.dart';
import '../models/recommendation_item_model.dart';
import '../models/review_item_model.dart';

class ActorProfileController extends GetxController {
  Rx<ActorProfileModel> actorProfileModel = ActorProfileModel().obs;
  RxList<ReviewItemModel> reviews = <ReviewItemModel>[].obs;
  RxList<RecommendationItemModel> recommendations =
      <RecommendationItemModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    initializeData();
  }

  void initializeData() {
    actorProfileModel.value = ActorProfileModel(
      name: 'Пример Примеров'.obs,
      rating: '3.4'.obs,
      price: 'от 1 000 000 UZS/Смена'.obs,
      instagramHandle: 'primer.actor'.obs,
      socialHandle: 'primer.actor'.obs,
      bio:
          'Я профессиональный актер с 6-летним опытом в кино и рекламе.\nСнимался в более чем 20 проектах.\nРаботал с крупными студиями в Узбекистане и Казахстане. Доступ...'
              .obs,
      skills:
          'Эмоциональная игра\nСценическая речь\nВладение английским и русским\nТанец, бой, верховая езда'
              .obs,
      isFullBioVisible: false.obs,
    );

    reviews.value = [
      ReviewItemModel(
        reviewerName: 'Пример Примеров'.obs,
        reviewerRole: 'Режиссёр'.obs,
        reviewText: 'Крутой актер, быстро вживается в роль!'.obs,
        rating: 5.obs,
        date: '01.05.2025'.obs,
        images: <String>[
          ImageConstant.img,
          ImageConstant.img,
          ImageConstant.img,
          ImageConstant.img,
        ].obs,
      ),
      ReviewItemModel(
        reviewerName: 'Пример Примеров'.obs,
        reviewerRole: 'Режиссёр'.obs,
        reviewText: 'Крутой актер, быстро вживается в роль!'.obs,
        rating: 5.obs,
        date: '01.05.2025'.obs,
        images: <String>[
          ImageConstant.img,
          ImageConstant.img,
          ImageConstant.img,
          ImageConstant.img,
        ].obs,
      ),
    ];

    recommendations.value = [
      RecommendationItemModel(
        title: 'RODE Lavalier GO'.obs,
        price: 'от 120 000 UZS'.obs,
        company: 'SoundRental UZ'.obs,
        rating: '3.4'.obs,
        reviewCount: '( 11.3K Reviews )'.obs,
        imagePath: ImageConstant.imgImagePlaceholder17.obs,
        isFavorite: false.obs,
      ),
      RecommendationItemModel(
        title: 'SmokeMaster 90'.obs,
        price: 'от 250 000 UZS'.obs,
        company: 'FX Lab Studio'.obs,
        rating: '3.4'.obs,
        reviewCount: '( 11.3K Reviews )'.obs,
        imagePath: ImageConstant.imgImagePlaceholder18.obs,
        isFavorite: false.obs,
      ),
      RecommendationItemModel(
        title: 'Фотограф'.obs,
        price: 'от 450 000 UZS'.obs,
        company: 'UZ MEDIA'.obs,
        rating: '3.4'.obs,
        reviewCount: '( 11.3K Reviews )'.obs,
        imagePath: ImageConstant.imgImagePlaceholder19.obs,
        isFavorite: false.obs,
      ),
      RecommendationItemModel(
        title: 'Актер массовки'.obs,
        price: 'от 80 000 UZS'.obs,
        company: 'CASTING UZ'.obs,
        rating: '3.4'.obs,
        reviewCount: '( 11.3K Reviews )'.obs,
        imagePath: ImageConstant.imgImagePlaceholder20.obs,
        isFavorite: false.obs,
      ),
    ];
  }

  void viewPortfolio() {
    Get.snackbar(
      'Портфолио',
      'Открытие портфолио...',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void showFullBio() {
    actorProfileModel.value.isFullBioVisible?.value =
        !(actorProfileModel.value.isFullBioVisible?.value ?? false);
  }

  void leaveReview() {
    Get.snackbar(
      'Отзыв',
      'Оставить отзыв...',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void toggleFavorite() {
    Get.snackbar(
      'Избранное',
      'Добавлено в избранное!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void contactActor() {
    Get.snackbar(
      'Связаться',
      'Связаться с актером...',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void toggleRecommendationFavorite(RecommendationItemModel recommendation) {
    recommendation.isFavorite?.value =
        !(recommendation.isFavorite?.value ?? false);
  }
}
