import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:usahmaaz/common/widget/image/u_rounded_image.dart';
import 'package:usahmaaz/utils/constants/sizes.dart';
import '../../../../../common/widget/custom_shapes/containers/u_rounded_container.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/helpers/helper_functions.dart';
import '../../../controller/product_image_controller.dart';

class UProductImageSlider extends StatelessWidget {
  const UProductImageSlider({
    super.key,
    required this.images,
  });

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    final controller = Get.find<ProductImageController>();

    return URoundedContainer(
      backgroundColor: dark ? UColors.darkGrey : UColors.light,
      child: Column(
        children: [
          // Big Image
          SizedBox(
            height: 300,
            child: Padding(
              padding: EdgeInsets.all(USizes.productImageRadius * 2),
              child: Center(
                child: Obx(
                      () {
                    final imageIndex = controller.selectedProductImage.value;
                    final imageUrl = images.isNotEmpty
                        ? images[imageIndex]
                        : 'assets/images/default_product.jpg';

                    return GestureDetector(
                      onTap: () => _showImagePopup(context, imageUrl),
                      child: URoundedImage(
                        height: 200,
                        width: 200,
                        imageUrl: imageUrl,
                        applyImageRadius: true,
                        isNetworkImage: true,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // Image Slider
          if (images.length > 1)
            SizedBox(
              height: 80,
              child: Padding(
                padding:  EdgeInsets.only(bottom: USizes.defaultSpace),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemCount: images.length,
                  separatorBuilder: (_, __) =>  SizedBox(width: USizes.spaceBtnItems),
                  itemBuilder: (_, index) => Obx(
                        () => GestureDetector(
                      onTap: () => controller.updateSelectedImage(index),
                      child: URoundedContainer(
                        width: 80,
                        backgroundColor: dark ? UColors.dark : UColors.white,
                        padding:  EdgeInsets.all(USizes.sm),
                        child: URoundedImage(
                          imageUrl: images[index],
                          backgroundColor: dark ? UColors.dark : UColors.light,
                          isNetworkImage: true,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
  void _showImagePopup(BuildContext context, String imageUrl) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isPortrait = screenHeight > screenWidth;

    showDialog(
      context: context,
      builder: (context) => Dialog(
        insetPadding: _calculateDialogPadding(screenWidth, screenHeight),
        child: Container(
          constraints: BoxConstraints(
            maxWidth: _calculateMaxWidth(screenWidth),
            maxHeight: _calculateMaxHeight(screenHeight),
          ),
          child: Stack(
            children: [
              // Main Image
              Center(
                child: URoundedImage(
                  imageUrl: imageUrl,
                  isNetworkImage: true,
                  width: _calculateImageWidth(screenWidth, isPortrait),
                  height: _calculateImageHeight(screenHeight, isPortrait),
                  fit: BoxFit.contain,
                ),
              ),

              // Close Button
              Positioned(
                top: _calculateCloseButtonPosition(screenHeight),
                right: _calculateCloseButtonPosition(screenWidth),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(_calculateBorderRadius(screenWidth)),
                  ),
                  child: IconButton(
                    icon: Icon(
                      Icons.close,
                      color: Colors.white,
                      size: _calculateIconSize(screenWidth),
                    ),
                    onPressed: () => Get.back(),
                    padding: _calculateIconPadding(screenWidth),
                  ),
                ),
              ),

              // Optional: Zoom Controls for larger screens
              if (screenWidth > 600)
                Positioned(
                  bottom: _calculateZoomControlsPosition(screenHeight),
                  right: _calculateZoomControlsPosition(screenWidth),
                  child: Row(
                    children: [
                      _buildZoomControlButton(
                        context,
                        Icons.zoom_out,
                            () => _zoomOut(),
                        screenWidth,
                      ),
                      SizedBox(width: _calculateSpace(screenWidth)),
                      _buildZoomControlButton(
                        context,
                        Icons.zoom_in,
                            () => _zoomIn(),
                        screenWidth,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

// Responsive calculation methods
  EdgeInsets _calculateDialogPadding(double screenWidth, double screenHeight) {
    if (screenWidth < 350) return  EdgeInsets.all(8);
    if (screenWidth < 600) return  EdgeInsets.all(12);
    if (screenWidth < 900) return  EdgeInsets.all(16);
    return  EdgeInsets.all(20);
  }

  double _calculateMaxWidth(double screenWidth) {
    if (screenWidth < 350) return screenWidth * 0.9;
    if (screenWidth < 600) return screenWidth * 0.85;
    if (screenWidth < 900) return screenWidth * 0.75;
    return screenWidth * 0.6;
  }

  double _calculateMaxHeight(double screenHeight) {
    if (screenHeight < 500) return screenHeight * 0.8;
    if (screenHeight < 700) return screenHeight * 0.75;
    if (screenHeight < 900) return screenHeight * 0.7;
    return screenHeight * 0.65;
  }

  double _calculateImageWidth(double screenWidth, bool isPortrait) {
    if (isPortrait) {
      if (screenWidth < 350) return screenWidth * 0.7;
      if (screenWidth < 600) return screenWidth * 0.65;
      return screenWidth * 0.6;
    } else {
      // Landscape mode
      if (screenWidth < 600) return screenWidth * 0.4;
      if (screenWidth < 900) return screenWidth * 0.35;
      return screenWidth * 0.3;
    }
  }

  double _calculateImageHeight(double screenHeight, bool isPortrait) {
    if (isPortrait) {
      if (screenHeight < 500) return screenHeight * 0.4;
      if (screenHeight < 700) return screenHeight * 0.45;
      if (screenHeight < 900) return screenHeight * 0.5;
      return screenHeight * 0.55;
    } else {
      // Landscape mode
      if (screenHeight < 500) return screenHeight * 0.6;
      if (screenHeight < 700) return screenHeight * 0.65;
      return screenHeight * 0.7;
    }
  }

  double _calculateCloseButtonPosition(double dimension) {
    if (dimension < 500) return 4;
    if (dimension < 700) return 8;
    if (dimension < 900) return 12;
    return 16;
  }

  double _calculateBorderRadius(double screenWidth) {
    if (screenWidth < 350) return 12;
    if (screenWidth < 600) return 16;
    if (screenWidth < 900) return 20;
    return 24;
  }

  double _calculateIconSize(double screenWidth) {
    if (screenWidth < 350) return 16;
    if (screenWidth < 600) return 18;
    if (screenWidth < 900) return 20;
    return 24;
  }

  EdgeInsets _calculateIconPadding(double screenWidth) {
    if (screenWidth < 350) return const EdgeInsets.all(4);
    if (screenWidth < 600) return const EdgeInsets.all(6);
    if (screenWidth < 900) return const EdgeInsets.all(8);
    return const EdgeInsets.all(10);
  }

  double _calculateZoomControlsPosition(double dimension) {
    if (dimension < 500) return 8;
    if (dimension < 700) return 12;
    if (dimension < 900) return 16;
    return 20;
  }

  double _calculateSpace(double screenWidth) {
    if (screenWidth < 350) return 4;
    if (screenWidth < 600) return 6;
    return 8;
  }

  Widget _buildZoomControlButton(
      BuildContext context,
      IconData icon,
      VoidCallback onPressed,
      double screenWidth,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(_calculateBorderRadius(screenWidth)),
      ),
      child: IconButton(
        icon: Icon(
          icon,
          color: Colors.white,
          size: _calculateIconSize(screenWidth) * 0.8,
        ),
        onPressed: onPressed,
        padding: _calculateIconPadding(screenWidth),
      ),
    );
  }

// Optional zoom functionality
  void _zoomIn() {
    // Implement zoom in functionality
    // You can use a controller to manage zoom state
  }

  void _zoomOut() {
    // Implement zoom out functionality
    // You can use a controller to manage zoom state
  }
}