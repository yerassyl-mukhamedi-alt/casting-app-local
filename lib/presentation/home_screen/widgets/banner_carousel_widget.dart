import 'package:flutter/material.dart';
import 'dart:async';
import '../../../core/app_export.dart';
import '../../../widgets/custom_image_view.dart';
import '../models/banner_model.dart';

class BannerCarouselWidget extends StatefulWidget {
  final List<BannerModel> banners;
  final Function(BannerModel) onBannerTap;

  const BannerCarouselWidget({
    Key? key,
    required this.banners,
    required this.onBannerTap,
  }) : super(key: key);

  @override
  State<BannerCarouselWidget> createState() => _BannerCarouselWidgetState();
}

class _BannerCarouselWidgetState extends State<BannerCarouselWidget> {
  int _currentIndex = 0;
  late PageController _pageController;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: 0,
    );
    _startAutoPlay();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    if (widget.banners.length > 1) {
      _timer = Timer.periodic(Duration(seconds: 5), (Timer timer) {
        if (_currentIndex < widget.banners.length - 1) {
          _currentIndex++;
        } else {
          _currentIndex = 0;
        }
        if (_pageController.hasClients) {
          _pageController.animateToPage(
            _currentIndex,
            duration: Duration(milliseconds: 800),
            curve: Curves.fastOutSlowIn,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.banners.isEmpty) {
      return SizedBox.shrink();
    }

    return Column(
      children: [
        SizedBox(
          height: 200.h,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemCount: widget.banners.length,
            itemBuilder: (context, index) {
              final banner = widget.banners[index];
              return GestureDetector(
                onTap: () => widget.onBannerTap(banner),
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 16.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.h),
                    boxShadow: [
                      BoxShadow(
                        color: appTheme.blackCustom.withAlpha(51),
                        blurRadius: 10.h,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16.h),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        CustomImageView(
                          imagePath: banner.imageUrl!.value,
                          fit: BoxFit.cover,
                          placeHolder: ImageConstant.imgImagePlaceholder,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                appTheme.blackCustom.withAlpha(153),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 24.h,
                          left: 24.h,
                          right: 24.h,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                banner.title!.value,
                                style: TextStyleHelper.instance.headline24Bold2.copyWith(
                                  color: appTheme.whiteCustom,
                                  shadows: [
                                    Shadow(
                                      offset: Offset(0, 2),
                                      blurRadius: 4,
                                      color: appTheme.blackCustom.withAlpha(102),
                                    ),
                                  ],
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (banner.description!.value.isNotEmpty) ...[
                                SizedBox(height: 8.h),
                                Text(
                                  banner.description!.value,
                                  style: TextStyleHelper.instance.body14.copyWith(
                                    color: appTheme.whiteCustom.withAlpha(204),
                                    shadows: [
                                      Shadow(
                                        offset: Offset(0, 1),
                                        blurRadius: 2,
                                        color: appTheme.blackCustom.withAlpha(102),
                                      ),
                                    ],
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        if (widget.banners.length > 1) ...[
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: widget.banners.asMap().entries.map((entry) {
              return GestureDetector(
                onTap: () => _pageController.animateToPage(
                  entry.key,
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                ),
                child: Container(
                  width: _currentIndex == entry.key ? 24.h : 8.h,
                  height: 4.h,
                  margin: EdgeInsets.symmetric(horizontal: 4.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2.h),
                    color: _currentIndex == entry.key
                        ? appTheme.colorFF8080
                        : appTheme.whiteCustom.withAlpha(51),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ],
    );
  }
}