import 'dart:math';
import 'package:get/get.dart';
import 'package:tween_s_application/presentation/main_page_screen/models/main_page_model.dart';
import '../../../data/models/service_model.dart';
import '../../../core/utils/image_constant.dart';

class MainPageController extends GetxController {
  Rx<MainPageModel> mainPageModelObj = MainPageModel().obs;
  
  final List<String> serviceNames = [
    'Александр Петров - Фотограф',
    'Мария Иванова - Визажист',
    'Студия "АртФильм" - Видеосъемка',
    'Елена Смирнова - Стилист',
    'Дмитрий Козлов - Оператор',
    'Анна Волкова - Гример',
    'Сергей Николаев - Звукорежиссер',
    'Ольга Белова - Костюмер',
    'Павел Морозов - Режиссер',
    'Наталья Соколова - Продюсер',
    'Иван Лебедев - Монтажер',
    'Екатерина Новикова - Хореограф',
  ];
  
  final List<String> serviceDescriptions = [
    'Профессиональная фотосъемка для кино и рекламы',
    'Макияж для съемок, показов и мероприятий',
    'Полный цикл видеопроизводства',
    'Подбор образов и стилизация',
    'Съемка на профессиональное оборудование',
    'Грим для театра и кино',
    'Запись и обработка звука',
    'Создание и подбор костюмов',
    'Режиссура клипов и рекламы',
    'Организация съемочного процесса',
    'Профессиональный монтаж видео',
    'Постановка танцев и движений',
  ];
  
  final List<String> categories = [
    'Фотография',
    'Визаж',
    'Видеосъемка',
    'Стиль',
    'Операторская работа',
    'Грим',
    'Звук',
    'Костюмы',
    'Режиссура',
    'Продюсирование',
    'Монтаж',
    'Хореография',
  ];
  
  final List<String> locations = [
    'Алматы',
    'Астана',
    'Шымкент',
    'Караганда',
    'Актобе',
    'Тараз',
    'Павлодар',
    'Усть-Каменогорск',
  ];
  
  final List<String> serviceImages = [
    ImageConstant.imgImagePlaceholder,
    ImageConstant.imgImagePlaceholder1,
    ImageConstant.imgImagePlaceholder2,
    ImageConstant.imgImagePlaceholder3,
    ImageConstant.imgImagePlaceholder4,
    ImageConstant.imgImagePlaceholder5,
    ImageConstant.imgImagePlaceholder6,
    ImageConstant.imgImagePlaceholder7,
    ImageConstant.imgImagePlaceholder8,
    ImageConstant.imgImagePlaceholder9,
    ImageConstant.imgImagePlaceholder10,
    ImageConstant.imgImagePlaceholder11,
  ];

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
  
  void generateRandomServices() {
    print('Generating random services...');
    final random = Random();
    final List<ServiceModel> newServices = [];
    
    List<int> usedIndices = [];
    for (int i = 0; i < 4; i++) {
      int index;
      do {
        index = random.nextInt(serviceNames.length);
      } while (usedIndices.contains(index));
      usedIndices.add(index);
      
      final service = ServiceModel(
        id: DateTime.now().millisecondsSinceEpoch.toString() + '_$i',
        title: serviceNames[index],
        description: serviceDescriptions[index],
        category: categories[index],
        price: (random.nextInt(4500) + 500).toDouble(),
        rating: (random.nextDouble() * 1.5 + 3.5),
        imageUrl: serviceImages[random.nextInt(serviceImages.length)],
        location: locations[random.nextInt(locations.length)],
        reviewsCount: random.nextInt(50) + 5,
        isAvailable: random.nextBool() || true,
      );
      
      newServices.add(service);
    }
    
    print('Generated ${newServices.length} services');
    mainPageModelObj.value.services.clear();
    mainPageModelObj.value.services.addAll(newServices);
    print('Services in model: ${mainPageModelObj.value.services.length}');
  }
}