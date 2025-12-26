import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import './controller/service_detail_controller.dart';

class ServiceDetailScreen extends StatelessWidget {
  ServiceDetailScreen({Key? key}) : super(key: key);

  final ServiceDetailController controller = Get.put(ServiceDetailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.blackCustom,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageConstant.imgGroupGray90007891x391),
            fit: BoxFit.cover,
          
            opacity: 0.3,
          ),
        ),
        child: Obx(() {
        if (controller.isLoading.value) {
          return Center(
            child: CircularProgressIndicator(
              color: appTheme.colorFF8080,
            ),
          );
        }
        
        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(16.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    controller.errorMessage.value,
                    style: TextStyleHelper.instance.body14.copyWith(
                      color: Colors.black54,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16.h),
                  ElevatedButton(
                    onPressed: () => controller.onBackPressed(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appTheme.colorFF8080,
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Назад'),
                  ),
                ],
              ),
            ),
          );
        }
        
        if (controller.serviceDetail.isEmpty) {
          return Center(
            child: Text(
              'No service data available',
              style: TextStyleHelper.instance.body14.copyWith(
                color: Colors.black54,
              ),
            ),
          );
        }
        
        return Stack(
          children: [
            // Main Content
            SingleChildScrollView(
              child: Column(
                children: [
                  // Service Images
                  _buildImageGallery(),
                  
                  // Service Content
                  Container(
                    color: Colors.transparent,
                    child: Column(
                      children: [
                        // White Info Card
                        Container(
                          margin: EdgeInsets.all(16.h),
                          padding: EdgeInsets.all(16.h),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.h),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Title
                              Text(
                                controller.serviceDetail['title'] ?? '',
                                style: TextStyleHelper.instance.title20Bold.copyWith(
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 12.h),
                              
                              // Price
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 8.h),
                                decoration: BoxDecoration(
                                  color: appTheme.colorFF8080.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8.h),
                                ),
                                child: Text(
                                  controller.formattedPrice,
                                  style: TextStyleHelper.instance.title18Bold.copyWith(
                                    color: appTheme.colorFF8080,
                                  ),
                                ),
                              ),
                              SizedBox(height: 16.h),
                              
                              // Location
                              Row(
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    size: 20.h,
                                    color: Colors.grey[600],
                                  ),
                                  SizedBox(width: 8.h),
                                  Expanded(
                                    child: Text(
                                      '${controller.cityName}${controller.serviceAddress.isNotEmpty ? ', ${controller.serviceAddress}' : ''}',
                                      style: TextStyleHelper.instance.body14.copyWith(
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              
                              // Category Tags
                              SizedBox(height: 16.h),
                              Wrap(
                                spacing: 8.h,
                                runSpacing: 8.h,
                                children: [
                                  _buildTag(controller.categoryName),
                                  _buildTag(controller.subcategoryName),
                                ],
                              ),
                              
                              // Verified Badge
                              if (controller.isVerified) ...[
                                SizedBox(height: 16.h),
                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 6.h),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(20.h),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.verified, color: Colors.green, size: 16.h),
                                      SizedBox(width: 6.h),
                                      Text(
                                        'Проверенный продавец',
                                        style: TextStyleHelper.instance.body12.copyWith(
                                          color: Colors.green[700],
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        
                        // Description Card
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 16.h),
                          padding: EdgeInsets.all(16.h),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.h),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Описание',
                                style: TextStyleHelper.instance.title18Bold.copyWith(
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 12.h),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Obx(() {
                                    final description = controller.serviceDetail['description'] ?? 'Нет описания';
                                    final isLongText = description.length > 150;
                                    final isExpanded = controller.isDescriptionExpanded.value;
                                    
                                    return Container(
                                      width: double.infinity,
                                      child: Text(
                                        (!isExpanded && isLongText)
                                            ? '${description.substring(0, 150)}...'
                                            : description,
                                        style: TextStyleHelper.instance.body14.copyWith(
                                          color: Colors.grey[700],
                                          height: 1.5,
                                        ),
                                        maxLines: isExpanded ? null : 5,
                                        overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
                                        softWrap: true,
                                      ),
                                    );
                                  }),
                                  Obx(() {
                                    final description = controller.serviceDetail['description'] ?? 'Нет описания';
                                    final isLongText = description.length > 150;
                                    final isExpanded = controller.isDescriptionExpanded.value;
                                    
                                    if (isLongText) {
                                      return Column(
                                        children: [
                                          SizedBox(height: 8.h),
                                          GestureDetector(
                                            onTap: () => controller.toggleDescriptionExpanded(),
                                            child: Container(
                                              padding: EdgeInsets.symmetric(vertical: 4.h),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    isExpanded 
                                                        ? 'Свернуть' 
                                                        : 'Ещё',
                                                    style: TextStyleHelper.instance.body14Bold.copyWith(
                                                      color: appTheme.colorFFF78D,
                                                    ),
                                                  ),
                                                  SizedBox(width: 4.h),
                                                  Icon(
                                                    isExpanded
                                                        ? Icons.keyboard_arrow_up
                                                        : Icons.keyboard_arrow_down,
                                                    color: appTheme.colorFFF78D,
                                                    size: 18.h,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    }
                                    return SizedBox.shrink();
                                  }),
                                ],
                              ),
                            ],
                          ),
                        ),
                        
                        SizedBox(height: 16.h), // Add spacing between description and extra info
                        
                        // Dynamic Attributes Card
                        _buildDynamicAttributesCard(),
                        
                        SizedBox(height: 16.h), // Add spacing between extra info and user info
                        
                        // User Info Card
                        Container(
                          margin: EdgeInsets.all(16.h),
                          padding: EdgeInsets.all(16.h),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.h),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Продавец',
                                style: TextStyleHelper.instance.title18Bold.copyWith(
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Row(
                                children: [
                                  Container(
                                    width: 50.h,
                                    height: 50.h,
                                    decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.person_outline,
                                      color: Colors.grey[600],
                                      size: 24.h,
                                    ),
                                  ),
                                  SizedBox(width: 16.h),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          controller.userName,
                                          style: TextStyleHelper.instance.body14Bold.copyWith(
                                            color: Colors.black87,
                                          ),
                                        ),
                                        if (controller.userPhone.isNotEmpty) ...[
                                          SizedBox(height: 4.h),
                                          Text(
                                            controller.userPhone,
                                            style: TextStyleHelper.instance.body12.copyWith(
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                        if (controller.userEmail.isNotEmpty) ...[
                                          SizedBox(height: 2.h),
                                          Text(
                                            controller.userEmail,
                                            style: TextStyleHelper.instance.body12.copyWith(
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        
                        // Service Stats if any
                        if (controller.promotionLevel > 0 || controller.liftsRemaining > 0)
                          Container(
                            margin: EdgeInsets.fromLTRB(16.h, 0, 16.h, 16.h),
                            padding: EdgeInsets.all(16.h),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12.h),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                if (controller.promotionLevel > 0)
                                  _buildStatItem(
                                    Icons.trending_up,
                                    'Продвижение ${controller.promotionLevel}',
                                    Colors.orange,
                                  ),
                                if (controller.liftsRemaining > 0)
                                  _buildStatItem(
                                    Icons.rocket_launch,
                                    'Поднятий: ${controller.liftsRemaining}',
                                    appTheme.colorFF8080,
                                  ),
                              ],
                            ),
                          ),
                        
                        // Expiry Date
                        if (controller.formattedExpiryDate.isNotEmpty)
                          Container(
                            margin: EdgeInsets.fromLTRB(16.h, 0, 16.h, 16.h),
                            padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 12.h),
                            decoration: BoxDecoration(
                              color: Colors.orange.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8.h),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.schedule, color: Colors.orange[700], size: 18.h),
                                SizedBox(width: 8.h),
                                Text(
                                  controller.formattedExpiryDate,
                                  style: TextStyleHelper.instance.body12.copyWith(
                                    color: Colors.orange[700],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        
                        // Reviews Section
                        Container(
                          margin: EdgeInsets.fromLTRB(16.h, 0, 16.h, 16.h),
                          padding: EdgeInsets.all(16.h),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.h),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Отзывы',
                                style: TextStyleHelper.instance.title18Bold.copyWith(
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              
                              // Reviews List
                              Obx(() {
                                if (controller.reviews.isEmpty) {
                                  return Center(
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(vertical: 24.h),
                                      child: Column(
                                        children: [
                                          Icon(
                                            Icons.rate_review_outlined,
                                            size: 48.h,
                                            color: Colors.grey[400],
                                          ),
                                          SizedBox(height: 8.h),
                                          Text(
                                            'Пока нет отзывов',
                                            style: TextStyleHelper.instance.body14.copyWith(
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                          SizedBox(height: 4.h),
                                          Text(
                                            'Будьте первым!',
                                            style: TextStyleHelper.instance.body12.copyWith(
                                              color: Colors.grey[500],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }
                                
                                return ListView.separated(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: controller.reviews.length,
                                  separatorBuilder: (context, index) => Divider(
                                    color: Colors.grey[200],
                                    height: 24.h,
                                  ),
                                  itemBuilder: (context, index) {
                                    final review = controller.reviews[index];
                                    return _buildReviewItem(review);
                                  },
                                );
                              }),
                              
                              // Review Form or Leave Review Button
                              SizedBox(height: 20.h),
                              Obx(() {
                                if (controller.showReviewForm.value) {
                                  return _buildReviewForm();
                                } else {
                                  return Center(
                                    child: ElevatedButton(
                                      onPressed: () => controller.onLeaveReviewPressed(),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFFF78D2E),
                                        foregroundColor: Colors.white,
                                        padding: EdgeInsets.symmetric(horizontal: 32.h, vertical: 14.h),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12.h),
                                        ),
                                        elevation: 0,
                                      ),
                                      child: Text(
                                        'Оставить отзыв',
                                        style: TextStyleHelper.instance.body14Bold.copyWith(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                              }),
                            ],
                          ),
                        ),
                        
                        // Bottom spacing
                        SizedBox(height: 100.h),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // Top Bar
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top,
                  bottom: 8.h,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.5),
                      Colors.black.withOpacity(0.3),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => controller.onBackPressed(),
                      icon: Container(
                        padding: EdgeInsets.all(8.h),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_back,
                          color: Colors.black87,
                          size: 20.h,
                        ),
                      ),
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: () => controller.onFavoriteToggle(),
                      icon: Container(
                        padding: EdgeInsets.all(8.h),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Obx(() => Icon(
                          controller.isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: appTheme.colorFF8080,
                          size: 20.h,
                        )),
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Container(
                        padding: EdgeInsets.all(8.h),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.share_outlined,
                          color: Colors.black87,
                          size: 20.h,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Bottom Action Button
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.all(16.h),
                child: SafeArea(
                  top: false,
                  child: ElevatedButton(
                    onPressed: () => controller.onContactPressed(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appTheme.colorFF8080,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.h),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Связаться с продавцом',
                      style: TextStyleHelper.instance.body14Bold.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      })),
    );
  }

  Widget _buildImageGallery() {
    return Obx(() {
      final images = controller.serviceImages;
      
      if (images.isEmpty) {
        return Container(
          width: double.infinity,
          height: 350.h,
          child: CustomImageView(
            imagePath: ImageConstant.imgMask,
            width: double.infinity,
            height: 350.h,
            fit: BoxFit.cover,
          ),
        );
      }
      
      return Stack(
        children: [
          Container(
            width: double.infinity,
            height: 350.h,
            child: PageView.builder(
              onPageChanged: controller.onImageIndexChanged,
              itemCount: images.length,
              itemBuilder: (context, index) {
                return CustomImageView(
                  imagePath: images[index],
                  width: double.infinity,
                  height: 350.h,
                  fit: BoxFit.cover,
                );
              },
            ),
          ),
          if (images.length > 1)
            Positioned(
              bottom: 16.h,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  images.length,
                  (index) => Container(
                    margin: EdgeInsets.symmetric(horizontal: 4.h),
                    width: 8.h,
                    height: 8.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: controller.currentImageIndex.value == index
                          ? Colors.white
                          : Colors.white.withOpacity(0.5),
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }

  Widget _buildTag(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 6.h),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20.h),
      ),
      child: Text(
        text,
        style: TextStyleHelper.instance.body12.copyWith(
          color: Colors.grey[700],
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String text, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18.h, color: color),
        SizedBox(width: 6.h),
        Text(
          text,
          style: TextStyleHelper.instance.body12.copyWith(
            color: color,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildReviewItem(Map<String, dynamic> review) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Avatar
            Container(
              width: 40.h,
              height: 40.h,
              decoration: BoxDecoration(
                color: appTheme.colorFF8080.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  review['userName'].toString().substring(0, 1).toUpperCase(),
                  style: TextStyleHelper.instance.body14Bold.copyWith(
                    color: appTheme.colorFF8080,
                  ),
                ),
              ),
            ),
            SizedBox(width: 12.h),
            // Review Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        review['userName'] ?? '',
                        style: TextStyleHelper.instance.body14Bold.copyWith(
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        _formatReviewDate(review['date'] ?? ''),
                        style: TextStyleHelper.instance.body12.copyWith(
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  // Rating Stars
                  Row(
                    children: List.generate(5, (index) {
                      final rating = review['rating'] ?? 0;
                      return Icon(
                        index < rating ? Icons.star : Icons.star_border,
                        size: 16.h,
                        color: Colors.amber,
                      );
                    }),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    review['comment'] ?? '',
                    style: TextStyleHelper.instance.body14.copyWith(
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _formatReviewDate(String dateString) {
    if (dateString.isEmpty) return '';
    
    try {
      final date = DateTime.parse(dateString);
      final now = DateTime.now();
      final difference = now.difference(date).inDays;
      
      if (difference == 0) {
        return 'Сегодня';
      } else if (difference == 1) {
        return 'Вчера';
      } else if (difference < 7) {
        return '$difference дней назад';
      } else {
        final months = [
          'янв', 'фев', 'мар', 'апр', 'май', 'июн',
          'июл', 'авг', 'сен', 'окт', 'ноя', 'дек'
        ];
        return '${date.day} ${months[date.month - 1]}';
      }
    } catch (e) {
      return dateString;
    }
  }

  Widget _buildDynamicAttributesCard() {
    return Obx(() {
      final serviceData = controller.serviceDetail;
      
      // Define attribute mappings
      final attributeMappings = {
        // Personal attributes
        'firstName': 'Имя',
        'lastName': 'Фамилия',
        'patronymic': 'Отчество',
        'gender': 'Пол',
        'birthDate': 'Дата рождения',
        'citizenship': 'Гражданство',
        'nationality': 'Национальность',
        'location': 'Местоположение',
        
        // Work attributes
        'shift': 'Смена',
        'shiftPrice': 'Цена за смену',
        'activityType': 'Вид деятельности',
        'workExperience': 'Опыт работы',
        'skills': 'Навыки',
        
        // Physical attributes
        'appearanceType': 'Тип внешности',
        'height': 'Рост',
        'weight': 'Вес',
        'clothingSize': 'Размер одежды',
        'shoeSize': 'Размер обуви',
        'eyeColor': 'Цвет глаз',
        'hairColor': 'Цвет волос',
        
        // Equipment attributes
        'companyName': 'Название компании',
        'equipmentCategory': 'Категория оборудования',
        'equipmentName': 'Название оборудования',
        'shortDescription': 'Краткое описание',
        'technicalSpecs': 'Технические характеристики',
        'costPerShift': 'Стоимость аренды',
        
        // Skills and languages
        'languages': 'Языки',
        'otherLanguages': 'Другие языки',
        'basicSkills': 'Основные навыки',
        'sportsType': 'Вид спорта',
        'danceType': 'Вид танца',
        'instrumentType': 'Музыкальный инструмент',
        'otherSkills': 'Другие навыки',
        
        // Driving skills
        'vehicleTypes': 'Типы транспорта',
        'licenseCategories': 'Категории прав',
        'transmissionTypes': 'Коробка передач',
        
        // Social media
        'instagram': 'Instagram',
        'tiktok': 'TikTok',
        
        // About
        'aboutMe': 'О себе',
      };
      
      // Gender mapping
      final genderMap = {
        'male': 'Мужской',
        'female': 'Женский',
        'other': 'Другое',
      };
      
      // Shift mapping
      final shiftMap = {
        'day': 'Дневная',
        'night': 'Ночная',
        'flexible': 'Гибкая',
      };
      
      // Appearance type mapping
      final appearanceMap = {
        'european': 'Европейский',
        'asian': 'Азиатский',
        'mixed': 'Смешанный',
      };
      
      // Collect non-empty attributes
      final List<Widget> attributeWidgets = [];
      
      attributeMappings.forEach((key, label) {
        final value = serviceData[key];
        
        if (value != null && value.toString().isNotEmpty) {
          String displayValue = value.toString();
          
          // Apply special formatting
          if (key == 'gender' && genderMap.containsKey(value)) {
            displayValue = genderMap[value]!;
          } else if (key == 'shift' && shiftMap.containsKey(value)) {
            displayValue = shiftMap[value]!;
          } else if (key == 'appearanceType' && appearanceMap.containsKey(value)) {
            displayValue = appearanceMap[value]!;
          } else if (key == 'shiftPrice' || key == 'costPerShift') {
            displayValue = '${value} тенге/смена';
          } else if (key == 'height') {
            displayValue = '${value} см';
          } else if (key == 'weight') {
            displayValue = '${value} кг';
          } else if (value is List && value.isNotEmpty) {
            displayValue = value.join(', ');
          }
          
          // Skip if it's the same as description or aboutMe (to avoid duplication)
          if ((key == 'aboutMe' || key == 'shortDescription') && 
              (displayValue == serviceData['description'])) {
            return;
          }
          
          attributeWidgets.add(
            _buildAttributeRow(label, displayValue),
          );
        }
      });
      
      // If no attributes to display, return empty container
      if (attributeWidgets.isEmpty) {
        return SizedBox.shrink();
      }
      
      // Return the attributes card
      return Container(
        margin: EdgeInsets.symmetric(horizontal: 16.h),
        padding: EdgeInsets.all(16.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.h),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Дополнительная информация',
              style: TextStyleHelper.instance.title18Bold.copyWith(
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 16.h),
            ...attributeWidgets,
          ],
        ),
      );
    });
  }
  
  Widget _buildAttributeRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140.h,
            child: Text(
              label,
              style: TextStyleHelper.instance.body14.copyWith(
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyleHelper.instance.body14.copyWith(
                color: Colors.black87,
              ),
              softWrap: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewForm() {
    return Container(
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12.h),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with close button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Оставить отзыв',
                style: TextStyleHelper.instance.title18Bold.copyWith(
                  color: Colors.black87,
                ),
              ),
              IconButton(
                onPressed: () => controller.closeReviewForm(),
                icon: Icon(Icons.close, color: Colors.grey[600]),
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          
          // Rating selection
          Text(
            'Оценка*',
            style: TextStyleHelper.instance.body14.copyWith(
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8.h),
          Obx(() => Row(
            children: List.generate(5, (index) {
              final rating = index + 1;
              return GestureDetector(
                onTap: () => controller.setRating(rating),
                child: Icon(
                  controller.selectedRating.value >= rating
                      ? Icons.star
                      : Icons.star_border,
                  size: 32.h,
                  color: Colors.amber,
                ),
              );
            }),
          )),
          SizedBox(height: 16.h),
          
          // Comment input
          Text(
            'Комментарий',
            style: TextStyleHelper.instance.body14.copyWith(
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 8.h),
          TextField(
            controller: controller.reviewCommentController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Напишите ваш отзыв здесь...',
              hintStyle: TextStyleHelper.instance.body14.copyWith(
                color: Colors.grey[400],
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.h),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.h),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.h),
                borderSide: BorderSide(color: appTheme.colorFF8080),
              ),
              contentPadding: EdgeInsets.all(12.h),
            ),
            style: TextStyleHelper.instance.body14.copyWith(
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 16.h),
          
          // Submit and cancel buttons
          Row(
            children: [
              Expanded(
                child: Obx(() => ElevatedButton(
                  onPressed: controller.isSubmittingReview.value
                      ? null
                      : () => controller.submitReview(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appTheme.colorFF8080,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.h),
                    ),
                    elevation: 0,
                  ),
                  child: controller.isSubmittingReview.value
                      ? SizedBox(
                          height: 20.h,
                          width: 20.h,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          'Отправить',
                          style: TextStyleHelper.instance.body14Bold.copyWith(
                            color: Colors.white,
                          ),
                        ),
                )),
              ),
              SizedBox(width: 12.h),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => controller.closeReviewForm(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.grey[700],
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.h),
                    ),
                    side: BorderSide(color: Colors.grey[300]!),
                  ),
                  child: Text(
                    'Отмена',
                    style: TextStyleHelper.instance.body14Bold.copyWith(
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}