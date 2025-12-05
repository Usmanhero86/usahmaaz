import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import '../../../../providers/product_provider.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/device/device_utility.dart';
import '../../../../utils/helpers/helper_functions.dart';

class USearchContainer extends StatelessWidget {
  const USearchContainer({
    super.key,
    this.padding = const EdgeInsets.symmetric(horizontal: 24),
    required this.text,
    this.showBorder = true,
    this.showBackground = true,
    this.icon = Iconsax.search_normal,
    this.onSearchChanged,
    this.onSearchSubmitted,
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBorder;
  final EdgeInsetsGeometry padding;
  final Function(String)? onSearchChanged;
  final Function(String)? onSearchSubmitted;

  @override
  Widget build(BuildContext context) {
    final dark = UHelperFunctions.isDarkMode(context);
    final productController = Provider.of<ProductProvider>(
      context,
      listen: false,
    );

    return Padding(
      padding: padding,
      child: Container(
        width: UDeviceUtils.getScreenWidth(context),
        padding: const EdgeInsets.all(USizes.md),
        decoration: BoxDecoration(
          color: showBackground
              ? dark
                    ? UColors.dark
                    : Colors.grey[100]
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: showBorder ? Border.all(color: UColors.grey) : null,
        ),
        child: Row(
          children: [
            // Search Icon
            Icon(icon, color: dark ? UColors.darkerGrey : Colors.grey),
            const SizedBox(width: USizes.spaceBtnItems),

            // Expanded Search Field
            Expanded(
              child: TextField(
                controller: productController.searchTextController,
                decoration: InputDecoration(
                  hintText: text,
                  hintStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: dark ? UColors.darkerGrey : Colors.grey,
                  ),
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                  isDense: true,
                ),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: dark ? UColors.white : UColors.black,
                ),
                onChanged: (value) {
                  if (onSearchChanged != null) {
                    onSearchChanged!(value);
                  } else {
                    // Fallback to original behavior
                    if (value.length >= 2) {
                      productController.searchProducts(value);
                    } else if (value.isEmpty) {
                      productController.clearSearch();
                    }
                  }
                },
                onSubmitted: (value) {
                  if (onSearchSubmitted != null) {
                    onSearchSubmitted!(value);
                  } else {
                    // Fallback to original behavior
                    if (value.trim().isNotEmpty) {
                      productController.performInstantSearch(value);
                    }
                  }
                },
              ),
            ),

            // Search Action Buttons
            Consumer<ProductProvider>(
              builder: (context, controller, child) {
                final hasText = controller.searchTextController.text.isNotEmpty;
                final hasEnoughText =
                    controller.searchTextController.text.length >= 2;

                if (hasText) {
                  return Row(
                    children: [
                      // Search Button (visible when enough characters)
                      if (hasEnoughText)
                        IconButton(
                          icon: Icon(
                            Iconsax.search_status,
                            color: dark
                                ? UColors.primaryColor
                                : UColors.primaryColor,
                            size: 20,
                          ),
                          onPressed: () {
                            controller.performInstantSearch(
                              controller.searchTextController.text,
                            );
                          },
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          tooltip: 'Search',
                        ),

                      // Clear Button
                      IconButton(
                        icon: Icon(
                          Iconsax.close_circle,
                          color: dark ? UColors.darkerGrey : Colors.grey,
                          size: 20,
                        ),
                        onPressed: () {
                          controller.searchTextController.clear();
                          controller.clearSearch();
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        tooltip: 'Clear search',
                      ),
                    ],
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
