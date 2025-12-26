import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_image_view.dart';
import './controller/actor_profile_controller.dart';
import './widgets/recommendation_item_widget.dart';
import './widgets/review_item_widget.dart';

class ActorProfileScreen extends GetWidget<ActorProfileController> {
  const ActorProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.whiteCustom,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            _buildBackButton(),
            _buildImageSlider(),
            _buildActorInfo(),
            _buildReviewsSection(),
            _buildActionButtons(),
            _buildRecommendationsSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 132.h,
      width: double.infinity,
      child: CustomImageView(
        imagePath: ImageConstant.img1132x228,
        height: 132.h,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildBackButton() {
    return Padding(
      padding: EdgeInsets.only(
        left: 24.h,
        right: 24.h,
        top: 24.h,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Padding(
            padding: EdgeInsets.all(8.h),
            child: CustomImageView(
              imagePath: ImageConstant.imgFrame515,
              height: 24.h,
              width: 24.h,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageSlider() {
    return Container(
      margin: EdgeInsets.only(top: 16.h),
      child: Column(
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgImagePlaceholder239x232,
            height: 232.h,
            width: 239.h,
            fit: BoxFit.cover,
            radius: BorderRadius.circular(8.h),
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 8.h,
                height: 8.h,
                decoration: BoxDecoration(
                  color: appTheme.colorFFFF7A,
                  borderRadius: BorderRadius.circular(4.h),
                ),
              ),
              SizedBox(width: 4.h),
              Container(
                width: 8.h,
                height: 8.h,
                decoration: BoxDecoration(
                  color: appTheme.colorFFD1D5,
                  borderRadius: BorderRadius.circular(4.h),
                ),
              ),
              SizedBox(width: 4.h),
              Container(
                width: 8.h,
                height: 8.h,
                decoration: BoxDecoration(
                  color: appTheme.colorFFD1D5,
                  borderRadius: BorderRadius.circular(4.h),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Container(
            height: 1.h,
            color: appTheme.blackCustom,
          ),
        ],
      ),
    );
  }

  Widget _buildActorInfo() {
    return Padding(
      padding: EdgeInsets.all(16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Пример Примеров',
                      style: TextStyleHelper.instance.headline24Bold,
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        CustomImageView(
                          imagePath: ImageConstant.imgActionStarrate,
                          height: 24.h,
                          width: 24.h,
                        ),
                        SizedBox(width: 4.h),
                        Text(
                          '3.4',
                          style: TextStyleHelper.instance.body14Medium
                              .copyWith(color: appTheme.colorFF1118),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Container(
            height: 1.h,
            color: appTheme.blackCustom,
          ),
          SizedBox(height: 16.h),
          Text(
            'от 1 000 000 тенге/смена',
            style: TextStyleHelper.instance.title20Medium,
          ),
          SizedBox(height: 16.h),
          CustomButton(
            variant: CustomButtonVariant.textOnly,
            text: 'Посмотреть портфолио',
            backgroundColor: appTheme.colorFFFF7A,
            textColor: appTheme.whiteCustom,
            padding: EdgeInsets.symmetric(horizontal: 24.h, vertical: 8.h),
            borderRadius: 4.h,
            onPressed: () {
              controller.viewPortfolio();
            },
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgInstagramicon1,
                height: 24.h,
                width: 24.h,
              ),
              SizedBox(width: 8.h),
              Text(
                'primer.actor',
                style: TextStyleHelper.instance.body14Medium
                    .copyWith(color: appTheme.blackCustom),
              ),
              SizedBox(width: 16.h),
              CustomImageView(
                imagePath: ImageConstant.imgFjk1,
                height: 24.h,
                width: 24.h,
              ),
              SizedBox(width: 8.h),
              Text(
                'primer.actor',
                style: TextStyleHelper.instance.body14Medium
                    .copyWith(color: appTheme.blackCustom),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          Text(
            'О себе:',
            style: TextStyleHelper.instance.body14Bold2,
          ),
          SizedBox(height: 8.h),
          Text(
            'Я профессиональный актер с 6-летним опытом в кино и рекламе.\nСнимался в более чем 20 проектах.\nРаботал с крупными студиями в Узбекистане и Казахстане. Доступ...',
            style: TextStyleHelper.instance.body14
                .copyWith(color: appTheme.colorFF1118, height: 1.5),
          ),
          SizedBox(height: 8.h),
          GestureDetector(
            onTap: () {
              controller.showFullBio();
            },
            child: Text(
              'Показать полностью',
              style: TextStyleHelper.instance.body12Bold2,
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'Навыки:',
            style: TextStyleHelper.instance.body14Bold2,
          ),
          SizedBox(height: 12.h),
          Padding(
            padding: EdgeInsets.only(left: 8.h),
            child: Text(
              'Эмоциональная игра\nСценическая речь\nВладение английским и русским\nТанец, бой, верховая езда',
              style: TextStyleHelper.instance.body14
                  .copyWith(color: appTheme.colorFF1118, height: 2.0),
            ),
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  Widget _buildReviewsSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      child: Column(
        children: [
          Text(
            'Отзывы',
            style: TextStyleHelper.instance.title20Bold
                .copyWith(color: appTheme.colorFF1118),
          ),
          SizedBox(height: 24.h),
          Container(
            height: 1.h,
            color: appTheme.blackCustom,
          ),
          SizedBox(height: 24.h),
          Obx(() => ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: controller.reviews.length,
                itemBuilder: (context, index) {
                  return ReviewItemWidget(
                    review: controller.reviews[index],
                  );
                },
                separatorBuilder: (context, index) => Column(
                  children: [
                    SizedBox(height: 24.h),
                    Container(
                      height: 1.h,
                      color: appTheme.blackCustom,
                    ),
                    SizedBox(height: 24.h),
                  ],
                ),
              )),
          SizedBox(height: 24.h),
          CustomButton(
            variant: CustomButtonVariant.textOnly,
            text: 'Оставьте отзыв',
            backgroundColor: appTheme.colorFFFF7A,
            textColor: appTheme.whiteCustom,
            padding: EdgeInsets.symmetric(horizontal: 32.h, vertical: 12.h),
            borderRadius: 8.h,
            onPressed: () {
              controller.leaveReview();
            },
          ),
          SizedBox(height: 24.h),
          Container(
            height: 1.h,
            color: appTheme.blackCustom,
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  variant: CustomButtonVariant.textWithIcon,
                  text: 'Избранное',
                  iconPath: ImageConstant.imgHeartYellow900,
                  textColor: appTheme.colorFFFF7A,
                  borderColor: appTheme.colorFFFF7A,
                  backgroundColor: appTheme.transparentCustom,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  borderRadius: 8.h,
                  onPressed: () {
                    controller.toggleFavorite();
                  },
                ),
              ),
              SizedBox(width: 12.h),
              Expanded(
                child: CustomButton(
                  variant: CustomButtonVariant.textWithIcon,
                  text: 'Связаться',
                  iconPath: ImageConstant.imgMobilefriendly,
                  textColor: appTheme.whiteCustom,
                  backgroundColor: appTheme.colorFFFF7A,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  borderRadius: 8.h,
                  onPressed: () {
                    controller.contactActor();
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 32.h),
          Container(
            height: 1.h,
            color: appTheme.blackCustom,
          ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  Widget _buildRecommendationsSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      child: Column(
        children: [
          Text(
            'Вам может понравиться',
            style: TextStyleHelper.instance.headline24Bold.copyWith(shadows: [
              Shadow(
                offset: Offset(0, 0),
                blurRadius: 8.h,
                color: appTheme.whiteCustom,
              ),
            ]),
          ),
          SizedBox(height: 32.h),
          Obx(() => GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12.h,
                  mainAxisSpacing: 16.h,
                  childAspectRatio: 0.7,
                ),
                itemCount: controller.recommendations.length,
                itemBuilder: (context, index) {
                  return RecommendationItemWidget(
                    recommendation: controller.recommendations[index],
                  );
                },
              )),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }
}
