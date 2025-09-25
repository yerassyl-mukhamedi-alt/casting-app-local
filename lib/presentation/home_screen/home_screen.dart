import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../core/localization/localization_service.dart';
import '../../widgets/custom_image_view.dart';
import '../../widgets/common_bottom_navigation.dart';
import '../../data/models/service_model.dart';
import './controller/home_controller.dart';
import './widgets/blog_article_widget.dart';
import './widgets/category_card_widget.dart';
import './widgets/offer_card_widget.dart';
import './widgets/banner_carousel_widget.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.blackCustom,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageConstant.imgGroupGray90007891x391),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.5),
              BlendMode.darken,
            ),
            opacity: 0.3,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                    children: [
                      _buildHeader(),
                      _buildSearchSection(),
                      _buildBannerCarousel(),
                      // _buildGenerateServicesButton(), // REMOVED: Generate services button
                      // _buildRandomServicesSection(), // REMOVED: Random services section
                      _buildCategoryGrid(),
                      _buildPromotionalBanner(),
                      _buildCurrentOffersSection(),
                      // _buildTestSection(), // REMOVED: API test section
                      _buildBlogSection(),
                      SizedBox(height: 80.h),
                    ],
                  ),
                  _buildLocationDropdown(), // Add the location dropdown overlay
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CommonBottomNavigation.buildBottomNavigation(selectedIndex: 0),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 57.h,
      margin: EdgeInsets.only(
        left: 16.h,
        right: 16.h,
        top: 64.h,
        bottom: 16.h,
      ),
      child: Center(
        child: CustomImageView(
          imagePath: ImageConstant.img162x150,
          height: 57.h,
          width: 150.h,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget _buildLocationDropdown() {
    return Obx(() => controller.showLocationDropdown.value
        ? Positioned(
            top: 180.h, // Position below search bar
            right: 16.h,
            width: 200.h,
            child: Container(
            constraints: BoxConstraints(maxHeight: 250.h),
            decoration: BoxDecoration(
              color: appTheme.whiteCustom,
              borderRadius: BorderRadius.circular(8.h),
              border: Border.all(color: appTheme.colorFF8080.withOpacity(0.3)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: controller.isLoadingLocations.value
                ? Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.h),
                      child: CircularProgressIndicator(
                        color: appTheme.colorFF8080,
                        strokeWidth: 2,
                      ),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    itemCount: controller.cities.length,
                    itemBuilder: (context, index) {
                      final city = controller.cities[index];
                      final isSelected = controller.selectedCity.value?.id == city.id;
                      
                      return InkWell(
                        onTap: () {
                          controller.selectedCity.value = city;
                          controller.selectedLocation.value = city.name;
                          controller.selectedLocationId.value = city.id;
                          controller.showLocationDropdown.value = false;
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.h,
                            vertical: 12.h,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected 
                                ? appTheme.colorFF8080.withOpacity(0.1)
                                : Colors.transparent,
                            border: Border(
                              bottom: BorderSide(
                                color: appTheme.colorFF8080.withOpacity(0.1),
                                width: 1,
                              ),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 18.h,
                                color: isSelected 
                                    ? appTheme.colorFF8080
                                    : Colors.grey,
                              ),
                              SizedBox(width: 12.h),
                              Expanded(
                                child: Text(
                                  city.name,
                                  style: TextStyleHelper.instance.body14.copyWith(
                                    color: isSelected 
                                        ? appTheme.colorFF8080
                                        : Colors.black87,
                                    fontWeight: isSelected 
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                  ),
                                ),
                              ),
                              if (isSelected)
                                Icon(
                                  Icons.check,
                                  size: 18.h,
                                  color: appTheme.colorFF8080,
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
            ),
          )
        : SizedBox());
  }

  Widget _buildSearchSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      child: Column(
        children: [
          Row(
            children: [
              // Search bar - takes most of the space
              Expanded(
                child: Container(
                  height: 37.h,
                  decoration: BoxDecoration(
                    color: appTheme.whiteCustom,
                    border: Border.all(color: appTheme.colorFF8080),
                    borderRadius: BorderRadius.circular(8.h),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: controller.searchController,
                          onChanged: (value) => controller.onSearchChanged(value),
                          decoration: InputDecoration(
                            hintText: 'Qidirish...',
                            hintStyle: TextStyleHelper.instance.body14,
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(horizontal: 16.h),
                          ),
                          style: TextStyleHelper.instance.body14,
                        ),
                      ),
                      Obx(() => controller.searchQuery.value.isNotEmpty
                          ? GestureDetector(
                              onTap: () => controller.clearSearch(),
                              child: Padding(
                                padding: EdgeInsets.only(right: 8.h),
                                child: Icon(
                                  Icons.clear,
                                  size: 20.h,
                                  color: appTheme.colorFF8080,
                                ),
                              ),
                            )
                          : SizedBox()),
                      Padding(
                        padding: EdgeInsets.only(right: 16.h),
                        child: CustomImageView(
                          imagePath: ImageConstant.imgSearch,
                          height: 15.h,
                          width: 14.h,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 8.h),
              // City dropdown - compact version
              GestureDetector(
                onTap: () {
                  controller.showLocationDropdown.value =
                      !controller.showLocationDropdown.value;
                },
                child: Container(
                  height: 37.h,
                  padding: EdgeInsets.symmetric(horizontal: 12.h),
                  decoration: BoxDecoration(
                    color: appTheme.whiteCustom,
                    borderRadius: BorderRadius.circular(8.h),
                    border: Border.all(
                      color: appTheme.colorFF8080,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.location_on,
                        color: appTheme.colorFF8080,
                        size: 14.h,
                      ),
                      SizedBox(width: 4.h),
                      Obx(() => ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: 80.h),
                        child: Text(
                          controller.selectedCity.value?.name ?? 'Toshkent',
                          style: TextStyleHelper.instance.body12.copyWith(
                            color: appTheme.blackCustom,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      )),
                      Icon(
                        Icons.arrow_drop_down,
                        color: appTheme.colorFF8080,
                        size: 18.h,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          // Search dropdown
          Obx(() => controller.showSearchDropdown.value
              ? Container(
                  margin: EdgeInsets.only(top: 4.h),
                  width: double.infinity,
                  constraints: BoxConstraints(maxHeight: 300.h),
                  decoration: BoxDecoration(
                    color: appTheme.whiteCustom,
                    borderRadius: BorderRadius.circular(8.h),
                    border: Border.all(color: appTheme.colorFF8080.withOpacity(0.3)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: controller.isSearching.value
                      ? Center(
                          child: Padding(
                            padding: EdgeInsets.all(20.h),
                            child: CircularProgressIndicator(
                              color: appTheme.colorFF8080,
                              strokeWidth: 2,
                            ),
                          ),
                        )
                      : controller.searchResults.isEmpty
                          ? Padding(
                              padding: EdgeInsets.all(16.h),
                              child: Text(
                                'Hech narsa topilmadi',
                                style: TextStyleHelper.instance.body14.copyWith(
                                  color: Colors.grey,
                                ),
                              ),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              itemCount: controller.searchResults.length,
                              itemBuilder: (context, index) {
                                final result = controller.searchResults[index];
                                return InkWell(
                                  onTap: () => controller.onSearchResultTap(result),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16.h,
                                      vertical: 12.h,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: appTheme.colorFF8080.withOpacity(0.1),
                                          width: 1,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        // Image or Icon
                                        Container(
                                          width: 40.h,
                                          height: 40.h,
                                          decoration: BoxDecoration(
                                            color: result['type'] == 'category'
                                                ? appTheme.colorFFFF7A.withOpacity(0.2)
                                                : appTheme.colorFF8080.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(8.h),
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(8.h),
                                            child: result['image'] != null
                                                ? CustomImageView(
                                                    imagePath: result['image'],
                                                    height: 40.h,
                                                    width: 40.h,
                                                    fit: BoxFit.cover,
                                                  )
                                                : Center(
                                                    child: Icon(
                                                      result['type'] == 'category'
                                                          ? Icons.category_outlined
                                                          : Icons.work_outline,
                                                      size: 20.h,
                                                      color: result['type'] == 'category'
                                                          ? appTheme.colorFFFF7A
                                                          : appTheme.colorFF8080,
                                                    ),
                                                  ),
                                          ),
                                        ),
                                        SizedBox(width: 12.h),
                                        // Title and subtitle
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                result['title'] ?? '',
                                                style: TextStyleHelper.instance.body14Bold,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              if (result['type'] == 'service' && result['price'] != null)
                                                Text(
                                                  '${result['price']} сум',
                                                  style: TextStyleHelper.instance.body12.copyWith(
                                                    color: appTheme.colorFF8080,
                                                  ),
                                                ),
                                              if (result['type'] == 'category')
                                                Text(
                                                  'Kategoriya',
                                                  style: TextStyleHelper.instance.body12.copyWith(
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                        // Arrow
                                        Icon(
                                          Icons.arrow_forward_ios,
                                          size: 16.h,
                                          color: Colors.grey,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                )
              : SizedBox()),
        ],
      ),
    );
  }

  Widget _buildBannerCarousel() {
    return Padding(
      padding: EdgeInsets.all(16.h),
      child: Obx(() {
        if (controller.isLoadingBanners.value) {
          return Container(
            height: 200.h,
            child: Center(
              child: CircularProgressIndicator(
                color: appTheme.colorFF8080,
              ),
            ),
          );
        }
        
        if (controller.banners.isEmpty) {
          // Don't show anything if no banners
          return SizedBox.shrink();
        }
        
        return BannerCarouselWidget(
          banners: controller.banners,
          onBannerTap: controller.onBannerTap,
        );
      }),
    );
  }


  Widget _buildCategoryGrid() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      child: Obx(() => GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16.h,
              mainAxisSpacing: 16.h,
              childAspectRatio: 0.85,
            ),
            itemCount: controller.categories.length,
            itemBuilder: (context, index) {
              return CategoryCardWidget(
                category: controller.categories[index],
                onTap: () =>
                    controller.onCategoryTap(controller.categories[index]),
              );
            },
          )),
    );
  }

  Widget _buildPromotionalBanner() {
    return Padding(
      padding: EdgeInsets.all(16.h),
      child: Container(
        decoration: BoxDecoration(
          color: appTheme.colorFF1A1A,
          borderRadius: BorderRadius.circular(28.h),
          boxShadow: [
            BoxShadow(
              color: appTheme.whiteCustom.withAlpha(77),
              blurRadius: 25.h,
              offset: Offset(0, 0),
            ),
          ],
        ),
        padding: EdgeInsets.all(24.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '1 May 2025 - 30 May 2025',
                    style: TextStyleHelper.instance.body12Bold
                        .copyWith(height: 1.25),
                  ),
                  SizedBox(height: 8.h),
                  Obx(() => Text(
                    tr('discount_banner_text'),
                    style: TextStyleHelper.instance.title20Bold2
                        .copyWith(height: 1.25),
                  )),
                ],
              ),
            ),
            CustomImageView(
              imagePath: ImageConstant.imgFrame425,
              height: 78.h,
              width: 170.h,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentOffersSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      child: Column(
        children: [
          Obx(() => Text(
            tr('promoted_services'),
            style: TextStyleHelper.instance.headline24Bold2.copyWith(
                color: appTheme.whiteCustom.withAlpha(128),
                height: 1.29,
                shadows: [
                  Shadow(
                    color: appTheme.whiteCustom.withAlpha(128),
                    blurRadius: 8.h,
                  ),
                ]),
          )),
          SizedBox(height: 24.h),
          Obx(() {
            if (controller.isLoadingServices.value) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 40.h),
                  child: CircularProgressIndicator(
                    color: appTheme.colorFF8080,
                  ),
                ),
              );
            }
            
            if (controller.servicesError.value.isNotEmpty && controller.offers.isEmpty) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 40.h),
                  child: Text(
                    controller.servicesError.value,
                    style: TextStyleHelper.instance.body14
                        .copyWith(color: appTheme.whiteCustom.withAlpha(128)),
                  ),
                ),
              );
            }
            
            return Column(
              children: List.generate(
                (controller.offers.length / 2).ceil(),
                (rowIndex) => Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
                  child: Row(
                    children: [
                      Expanded(
                        child: OfferCardWidget(
                          offer: controller.offers[rowIndex * 2],
                          onTap: () => controller
                              .onOfferTap(controller.offers[rowIndex * 2]),
                          onFavoriteToggle: () => controller.toggleFavorite(
                              controller.offers[rowIndex * 2]),
                        ),
                      ),
                      SizedBox(width: 12.h),
                      Expanded(
                        child: (rowIndex * 2 + 1 < controller.offers.length)
                            ? OfferCardWidget(
                                offer: controller.offers[rowIndex * 2 + 1],
                                onTap: () => controller.onOfferTap(
                                    controller.offers[rowIndex * 2 + 1]),
                                onFavoriteToggle: () =>
                                    controller.toggleFavorite(
                                        controller.offers[rowIndex * 2 + 1]),
                              )
                            : SizedBox(),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTestSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 24.h),
      child: Container(
        decoration: BoxDecoration(
          color: appTheme.colorFF1A1A,
          borderRadius: BorderRadius.circular(16.h),
          border: Border.all(color: appTheme.colorFF8080),
        ),
        padding: EdgeInsets.all(16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'API Sinovi',
              style: TextStyleHelper.instance.title20Bold2.copyWith(
                color: appTheme.whiteCustom,
              ),
            ),
            SizedBox(height: 16.h),
            Obx(() => ElevatedButton(
              onPressed: controller.isTestLoading.value 
                  ? null 
                  : () => controller.testFetchServices(),
              style: ElevatedButton.styleFrom(
                backgroundColor: appTheme.colorFF8080,
                foregroundColor: appTheme.whiteCustom,
                minimumSize: Size(double.infinity, 48.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.h),
                ),
              ),
              child: controller.isTestLoading.value
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 20.h,
                          height: 20.h,
                          child: CircularProgressIndicator(
                            color: appTheme.whiteCustom,
                            strokeWidth: 2,
                          ),
                        ),
                        SizedBox(width: 8.h),
                        Text(tr('loading') + '...'),
                      ],
                    )
                  : Text('Xizmatlarni yuklash (GET /api/services)'),
            )),
            SizedBox(height: 16.h),
            Text(
              'Javob:',
              style: TextStyleHelper.instance.body14Bold.copyWith(
                color: appTheme.whiteCustom,
              ),
            ),
            SizedBox(height: 8.h),
            Obx(() => Container(
              width: double.infinity,
              constraints: BoxConstraints(
                minHeight: 100.h,
                maxHeight: 500.h,
              ),
              decoration: BoxDecoration(
                color: appTheme.blackCustom,
                borderRadius: BorderRadius.circular(8.h),
                border: Border.all(color: appTheme.colorFF8080.withAlpha(51)),
              ),
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(12.h),
                child: SelectableText(
                  controller.apiResponse.value.isEmpty 
                      ? 'Xizmatlarni yuklash uchun tugmani bosing...' 
                      : controller.apiResponse.value,
                  style: TextStyleHelper.instance.body12.copyWith(
                    color: controller.apiResponse.value.startsWith('Error:')
                        ? Colors.red
                        : appTheme.whiteCustom.withAlpha(204),
                    fontFamily: 'monospace',
                  ),
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildBlogSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      child: Column(
        children: [
          Obx(() => Text(
            tr('blog_subtitle'),
            style: TextStyleHelper.instance.title20Bold2.copyWith(
                color: appTheme.whiteCustom.withAlpha(128),
                height: 3.2,
                shadows: [
                  Shadow(
                    color: appTheme.whiteCustom.withAlpha(128),
                    blurRadius: 8.h,
                  ),
                ]),
          )),
          SizedBox(height: 16.h),
          Obx(() {
            if (controller.isLoadingAdvices.value) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 40.h),
                  child: CircularProgressIndicator(
                    color: appTheme.colorFF8080,
                  ),
                ),
              );
            }
            
            if (controller.advicesError.value.isNotEmpty && controller.articles.isEmpty) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 40.h),
                  child: Text(
                    controller.advicesError.value,
                    style: TextStyleHelper.instance.body14
                        .copyWith(color: appTheme.whiteCustom.withAlpha(128)),
                  ),
                ),
              );
            }
            
            return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: controller.articles.map((article) {
                  return Padding(
                    padding: EdgeInsets.only(right: 16.h),
                    child: BlogArticleWidget(
                      article: article,
                      onTap: () => controller.onArticleTap(article),
                    ),
                  );
                }).toList(),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildGenerateServicesButton() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.h, vertical: 16.v),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () async {
          print('Button clicked!');
          await controller.generateRandomServices();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: appTheme.colorFFFF7A,
          foregroundColor: Colors.black87,
          padding: EdgeInsets.symmetric(
            horizontal: 24.h,
            vertical: 16.v,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.h),
          ),
          elevation: 2,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.auto_awesome,
              size: 24.adaptSize,
            ),
            SizedBox(width: 8.h),
            Text(
              "Сгенерировать 4 случайные услуги",
              style: TextStyle(
                fontSize: 16.fSize,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRandomServicesSection() {
    return Obx(() {
      if (controller.randomServices.isEmpty) {
        return SizedBox.shrink();
      }
      
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Сгенерированные услуги",
              style: TextStyle(
                fontSize: 22.fSize,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 20.v),
            SizedBox(
              height: 280.v,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: controller.randomServices.length,
                separatorBuilder: (context, index) => SizedBox(width: 16.h),
                itemBuilder: (context, index) {
                  final service = controller.randomServices[index];
                  return _buildServiceCard(service);
                },
              ),
            ),
            SizedBox(height: 20.v),
          ],
        ),
      );
    });
  }

  Widget _buildServiceCard(ServiceModel service) {
    return GestureDetector(
      onTap: () => controller.onRandomServiceTap(service),
      child: Container(
        width: 200.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.h),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              spreadRadius: 0,
              blurRadius: 10,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(16.h),
            ),
            child: CustomImageView(
              imagePath: service.imageUrl,
              height: 120.v,
              width: 200.h,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.fSize,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 4.v),
                Text(
                  service.category,
                  style: TextStyle(
                    fontSize: 12.fSize,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 8.v),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 14.adaptSize,
                      color: Colors.grey[500],
                    ),
                    SizedBox(width: 4.h),
                    Text(
                      service.location,
                      style: TextStyle(
                        fontSize: 12.fSize,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.v),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${service.price.toStringAsFixed(0)} сум",
                      style: TextStyle(
                        fontSize: 16.fSize,
                        fontWeight: FontWeight.bold,
                        color: appTheme.colorFFFF7A,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 14.adaptSize,
                          color: Colors.amber,
                        ),
                        SizedBox(width: 2.h),
                        Text(
                          service.rating.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 12.fSize,
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 2.h),
                        Text(
                          "(${service.reviewsCount})",
                          style: TextStyle(
                            fontSize: 11.fSize,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }
}
