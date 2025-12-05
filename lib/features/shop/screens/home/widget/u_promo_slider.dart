import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../common/widget/custom_shapes/containers/circular_container.dart';
import '../../../../../../common/widget/image/u_rounded_image.dart';
import '../../../../../../utils/constants/colors.dart';
import '../../../../../../utils/constants/sizes.dart';
import '../../../../../../providers/home_provider.dart';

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
    return Consumer<HomeProvider>(
      builder: (context, provider, child) {
        return Column(
          children: [
            SizedBox(height: height, child: _buildContent(context, provider)),
            SizedBox(height: USizes.spaceBtnItems),

            // Page indicators
            if ((useApiImages && provider.hasBanners) ||
                (!useApiImages && banners.isNotEmpty))
              _buildPageIndicator(provider),
          ],
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, HomeProvider provider) {
    // Show loading state
    if (useApiImages && provider.isLoading) {
      return _buildLoadingState(context);
    }
    // Show error state
    else if (useApiImages && provider.errorMessage.isNotEmpty) {
      return _buildErrorState(context, provider);
    }
    // Show API banners
    else if (useApiImages && provider.hasBanners) {
      return _buildCarousel(context, provider);
    }
    // Show local banners
    else if (!useApiImages && banners.isNotEmpty) {
      return _buildCarousel(context, provider);
    }
    // No banners available
    else {
      return _buildEmptyState(context);
    }
  }

  Widget _buildLoadingState(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(USizes.cardRadiusLg),
        color: Colors.grey[200],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: USizes.spaceBtnItems),
            Text(
              'Loading featured brands...',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, HomeProvider provider) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(USizes.cardRadiusLg),
        color: Colors.orange[50],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.warning_amber, color: Colors.orange, size: 40),
            SizedBox(height: USizes.spaceBtnItems),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: USizes.defaultSpace),
              child: Text(
                'Failed to load featured brands',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            SizedBox(height: USizes.spaceBtnItems / 2),
            ElevatedButton(
              onPressed: () => provider.refreshBanners(),
              child: Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(USizes.cardRadiusLg),
        color: Colors.grey[100],
      ),
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: USizes.defaultSpace),
          child: Text(
            'No featured brands available',
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
          ),
        ),
      ),
    );
  }

  Widget _buildCarousel(BuildContext context, HomeProvider provider) {
    final carouselBanners = useApiImages ? provider.promoBanners : banners;

    return CarouselSlider(
      options: CarouselOptions(
        viewportFraction: 1,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 3),
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeCenterPage: true,
        onPageChanged: (index, reason) {
          provider.updatePageIndicator(index);
        },
      ),
      items: carouselBanners
          .map(
            (imagePath) => SizedBox(
              width: double.infinity,
              child: _buildCarouselItem(imagePath),
            ),
          )
          .toList(),
    );
  }

  Widget _buildCarouselItem(String imagePath) {
    final isNetworkImage = imagePath.startsWith('http');
    final isAssetImage = imagePath.startsWith('assets/');

    if (isNetworkImage) {
      return URoundedImage(
        imageUrl: imagePath,
        isNetworkImage: true,
        applyImageRadius: true,
        fit: BoxFit.cover,
      );
    } else if (isAssetImage) {
      return URoundedImage(
        imageUrl: imagePath,
        isNetworkImage: false,
        applyImageRadius: true,
        fit: BoxFit.cover,
      );
    } else {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(USizes.cardRadiusLg),
          color: Colors.grey[300],
        ),
        child: Center(
          child: Text(
            'Invalid Image',
            style: TextStyle(color: Colors.grey[600]),
          ),
        ),
      );
    }
  }

  Widget _buildPageIndicator(HomeProvider provider) {
    final indicatorCount = useApiImages ? provider.bannerCount : banners.length;

    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (int i = 0; i < indicatorCount; i++)
            UCircularContainer(
              width: 20,
              height: 4,
              margin: EdgeInsets.only(right: 10),
              backgroundColor: provider.carouselCurrentIndex == i
                  ? UColors.primaryColor
                  : UColors.grey,
            ),
        ],
      ),
    );
  }
}
