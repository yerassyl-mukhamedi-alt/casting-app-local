import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_image_view.dart';
import './controller/film_production_teams_controller.dart';
import './widgets/team_card_widget.dart';

class FilmProductionTeamsScreen extends StatelessWidget {
  FilmProductionTeamsScreen({Key? key}) : super(key: key);

  final FilmProductionTeamsController controller =
      Get.put(FilmProductionTeamsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: appTheme.blackCustom,
          image: DecorationImage(
            image: AssetImage(ImageConstant.imgGroupGray90007891x391),
            fit: BoxFit.cover,
          
            opacity: 0.3,
          ),
        ),
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 16.h),
                child: Column(
                  children: [
                    _buildPreProductionSection(),
                    _buildProductionSection(),
                    _buildPostProductionSection(),
                    _buildDistributionSection(),
                    _buildAdditionalRolesSection(),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomImageView(
            imagePath: ImageConstant.img150x169,
            height: 50.h,
            width: 169.h,
          ),
          GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Row(
              children: [
                CustomImageView(
                  imagePath: ImageConstant.imgArrowleft,
                  height: 9.h,
                  width: 13.h,
                ),
                SizedBox(width: 8.h),
                Text(
                  'Назад',
                  style: TextStyleHelper.instance.body14SemiBold
                      .copyWith(color: appTheme.whiteCustom),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreProductionSection() {
    return Column(
      children: [
        Text(
          'Pre-production',
          style: TextStyleHelper.instance.title20Bold,
        ),
        SizedBox(height: 24.h),
        Obx(() => GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12.h,
                mainAxisSpacing: 12.h,
                childAspectRatio: 1.5,
              ),
              itemCount: controller.preProductionTeams.length,
              itemBuilder: (context, index) {
                return TeamCardWidget(
                  team: controller.preProductionTeams[index],
                  onTap: () => controller
                      .selectTeam(controller.preProductionTeams[index]),
                );
              },
            )),
        SizedBox(height: 32.h),
      ],
    );
  }

  Widget _buildProductionSection() {
    return Column(
      children: [
        Text(
          'production',
          style: TextStyleHelper.instance.title20Bold,
        ),
        SizedBox(height: 24.h),
        Obx(() => GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12.h,
                mainAxisSpacing: 12.h,
                childAspectRatio: 1.5,
              ),
              itemCount: controller.productionTeams.length > 6
                  ? 6
                  : controller.productionTeams.length,
              itemBuilder: (context, index) {
                return TeamCardWidget(
                  team: controller.productionTeams[index],
                  onTap: () =>
                      controller.selectTeam(controller.productionTeams[index]),
                );
              },
            )),
        SizedBox(height: 16.h),
        if (controller.productionTeams.length > 6)
          Obx(() => GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8.h,
                  mainAxisSpacing: 8.h,
                  childAspectRatio: 1.0,
                ),
                itemCount: controller.productionTeams.length - 6,
                itemBuilder: (context, index) {
                  return TeamCardWidget(
                    team: controller.productionTeams[index + 6],
                    onTap: () => controller
                        .selectTeam(controller.productionTeams[index + 6]),
                  );
                },
              )),
        SizedBox(height: 32.h),
      ],
    );
  }

  Widget _buildPostProductionSection() {
    return Column(
      children: [
        Text(
          'post-production',
          style: TextStyleHelper.instance.title20Bold,
        ),
        SizedBox(height: 24.h),
        Obx(() => GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12.h,
                mainAxisSpacing: 12.h,
                childAspectRatio: 1.5,
              ),
              itemCount: controller.postProductionTeams.length > 2
                  ? 2
                  : controller.postProductionTeams.length,
              itemBuilder: (context, index) {
                return TeamCardWidget(
                  team: controller.postProductionTeams[index],
                  onTap: () => controller
                      .selectTeam(controller.postProductionTeams[index]),
                );
              },
            )),
        SizedBox(height: 16.h),
        if (controller.postProductionTeams.length > 2)
          Obx(() => GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8.h,
                  mainAxisSpacing: 8.h,
                  childAspectRatio: 1.0,
                ),
                itemCount: controller.postProductionTeams.length - 2,
                itemBuilder: (context, index) {
                  return TeamCardWidget(
                    team: controller.postProductionTeams[index + 2],
                    onTap: () => controller
                        .selectTeam(controller.postProductionTeams[index + 2]),
                  );
                },
              )),
        SizedBox(height: 32.h),
      ],
    );
  }

  Widget _buildDistributionSection() {
    return Column(
      children: [
        Text(
          'дистрибуция',
          style: TextStyleHelper.instance.title20Bold,
        ),
        SizedBox(height: 24.h),
        Obx(() => GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12.h,
                mainAxisSpacing: 12.h,
                childAspectRatio: 1.5,
              ),
              itemCount: controller.distributionTeams.length,
              itemBuilder: (context, index) {
                return TeamCardWidget(
                  team: controller.distributionTeams[index],
                  onTap: () => controller
                      .selectTeam(controller.distributionTeams[index]),
                );
              },
            )),
        SizedBox(height: 32.h),
      ],
    );
  }

  Widget _buildAdditionalRolesSection() {
    return Column(
      children: [
        Text(
          'дополнительные роли',
          style: TextStyleHelper.instance.title20Bold,
        ),
        SizedBox(height: 24.h),
        Obx(() => GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12.h,
                mainAxisSpacing: 12.h,
                childAspectRatio: 1.5,
              ),
              itemCount: controller.additionalRoles.length,
              itemBuilder: (context, index) {
                return TeamCardWidget(
                  team: controller.additionalRoles[index],
                  onTap: () =>
                      controller.selectTeam(controller.additionalRoles[index]),
                );
              },
            )),
        SizedBox(height: 32.h),
      ],
    );
  }
}
