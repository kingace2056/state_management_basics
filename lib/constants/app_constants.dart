import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF7C5CFF);
  static const Color primaryLight = Color(0xFFA699FF);
  static const Color primaryDark = Color(0xFF5C3EFF);

  // Secondary Colors
  static const Color secondary = Color(0xFFFFA500);
  static const Color secondaryLight = Color(0xFFFFB84D);
  static const Color secondaryDark = Color(0xFFFF8C00);

  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF6B6B6B);
  static const Color greyLight = Color(0xFFF5F5F5);
  static const Color greyMedium = Color(0xFFCCCCCC);
  static const Color greyDark = Color(0xFF333333);

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF2196F3);
}

class AppDimensions {
  // Padding & Margin
  static const double paddingXSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 24.0;

  // Icon Sizes
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  static const double iconXLarge = 48.0;

  // Button Sizes
  static const double buttonHeight = 56.0;
  static const double buttonHeightSmall = 44.0;

  // Image Sizes
  static const double imageThumbnail = 80.0;
  static const double imageSmall = 120.0;
  static const double imageMedium = 200.0;
  static const double imageLarge = 300.0;
}

class AppStrings {
  // Navigation
  static const String home = 'Home';
  static const String cart = 'Cart';
  static const String profile = 'Profile';
  static const String search = 'Search';

  // Home Page
  static const String categories = 'Categories';
  static const String seeAll = 'See All';
  static const String topSelling = 'Top Selling';
  static const String newIn = 'New In';
  static const String featured = 'Featured';

  // Cart Page
  static const String cartTitle = 'Cart';
  static const String removeAll = 'Remove All';
  static const String subtotal = 'Subtotal';
  static const String shippingCost = 'Shipping Cost';
  static const String tax = 'Tax';
  static const String total = 'Total';
  static const String checkout = 'Checkout';
  static const String emptyCart = 'Your cart is empty';

  // Product Details
  static const String size = 'Size';
  static const String color = 'Color';
  static const String quantity = 'Quantity';
  static const String addToBag = 'Add to Bag';
  static const String description = 'Description';
  static const String shippingReturns = 'Shipping & Returns';
  static const String reviews = 'Reviews';

  // General
  static const String back = 'Back';
  static const String price = 'Price';
  static const String rating = 'Rating';
  static const String reviews_ = 'Reviews';
}

// Network image placeholders - Static random images with seeds
class NetworkImages {
  static const String placeholderProduct1 =
      'https://picsum.photos/seed/jacket1/400/400';
  static const String placeholderProduct2 =
      'https://picsum.photos/seed/jacket2/400/400';
  static const String placeholderProduct3 =
      'https://picsum.photos/seed/jacket3/400/400';
  static const String placeholderProduct4 =
      'https://picsum.photos/seed/product4/400/400';
  static const String placeholderProduct5 =
      'https://picsum.photos/seed/product5/400/400';
  static const String placeholderProduct6 =
      'https://picsum.photos/seed/product6/400/400';
  static const String placeholderProduct7 =
      'https://picsum.photos/seed/product7/400/400';
  static const String placeholderProduct8 =
      'https://picsum.photos/seed/product8/400/400';

  static const String placeholderAvatar =
      'https://picsum.photos/seed/avatar/100/100';
}
