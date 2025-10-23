import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../../common/widget/custom_shapes/containers/circular_container.dart';
import '../../../../../../common/widget/image/u_rounded_image.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../controller/home_controller.dart';

class UPromoSlider extends StatelessWidget {
  const UPromoSlider({
    super.key,
    this.useApiImages = true,
    this.banners = const [],
    this.height = 200,
  });

  final bool useApiImages;
  final List<String> banners;
  final double height;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Column(
      children: [
        // Use Expanded or SizedBox to constrain height
        SizedBox(
          height: height,
          child: _buildContent(context, controller),
        ),

        SizedBox(height: USizes.spaceBtnItems),

        // Page indicators (only show if we have banners)
        if ((useApiImages && controller.hasBanners) ||
            (!useApiImages && banners.isNotEmpty))
          _buildPageIndicator(controller),
      ],
    );
  }

  Widget _buildContent(BuildContext context, HomeController controller) {
    // Show loading state
    if (useApiImages && controller.isLoading.value) {
      return _buildLoadingState(context);
    }
    // Show error state
    else if (useApiImages && controller.errorMessage.isNotEmpty) {
      return _buildErrorState(context, controller);
    }
    // Show API banners
    else if (useApiImages && controller.hasBanners) {
      return _buildCarousel(context, controller);
    }
    // Show local banners
    else if (!useApiImages && banners.isNotEmpty) {
      return _buildCarousel(context, controller);
    }
    // No banners available
    else {
      return _buildEmptyState(context);
    }
  }

  Widget _buildLoadingState(BuildContext context) {
    return Container(
      width: double.infinity, // Take full width
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(USizes.cardRadiusLg),
        color: Colors.grey[200],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min, // Prevent overflow
          children: [
            CircularProgressIndicator(),
            SizedBox(height: USizes.spaceBtnItems),
            Text(
              'Loading promotions...',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, HomeController controller) {
    return Container(
      width: double.infinity, // Take full width
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(USizes.cardRadiusLg),
        color: Colors.orange[50],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min, // Prevent overflow
          children: [
            Icon(Icons.warning_amber, color: Colors.orange, size: 40),
            SizedBox(height: USizes.spaceBtnItems),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: USizes.defaultSpace),
              child: Text(
                'Failed to load promotions',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            SizedBox(height: USizes.spaceBtnItems / 2),
            ElevatedButton(
              onPressed: () => controller.refreshBanners(),
              child: Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      width: double.infinity, // Take full width
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(USizes.cardRadiusLg),
        color: Colors.grey[100],
      ),
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: USizes.defaultSpace),
          child: Text(
            'No promotions available',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCarousel(BuildContext context, HomeController controller) {
    final carouselBanners = useApiImages
        ? controller.promoBanners
        : banners;

    return CarouselSlider(
      options: CarouselOptions(
        viewportFraction: 1,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 3),
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeCenterPage: true,
        onPageChanged: (index, reason) {
          controller.updatePageIndicator(index);
        },
      ),
      items: carouselBanners.map((url) => Container(
        width: double.infinity, // Ensure full width
        child: URoundedImage(
          imageUrl: url,
          isNetworkImage: useApiImages || url.startsWith('http'),
          applyImageRadius: true,
          fit: BoxFit.cover,
        ),
      )).toList(),
    );
  }

  Widget _buildPageIndicator(HomeController controller) {
    final indicatorCount = useApiImages
        ? controller.bannerCount
        : banners.length;

    return Center(
      child: Obx(
            () => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (int i = 0; i < indicatorCount; i++)
              UCircularContainer(
                width: 20,
                height: 4,
                margin: EdgeInsets.only(right: 10),
                backgroundColor: controller.carouselCurrentIndex.value == i
                    ? UColors.primaryColor
                    : UColors.grey,
              ),
          ],
        ),
      ),
    );
  }
}