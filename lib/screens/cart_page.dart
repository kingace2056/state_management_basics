import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/product_model.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Sample cart items
  late List<CartItem> cartItems;

  @override
  void initState() {
    super.initState();
    cartItems = [
      CartItem(
        id: 1,
        product: sampleProducts[0],
        quantity: 1,
        selectedSize: 'M',
        selectedColor: 'Lemon',
      ),
      CartItem(
        id: 2,
        product: sampleProducts[1],
        quantity: 1,
        selectedSize: 'M',
        selectedColor: 'Black',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: cartItems.isEmpty
          ? _buildEmptyCart()
          : SingleChildScrollView(
              child: Column(
                children: [
                  _buildCartItemsList(),
                  SizedBox(height: AppDimensions.paddingLarge),
                  _buildPricingSummary(),
                  SizedBox(height: AppDimensions.paddingMedium),
                  _buildCouponSection(),
                  SizedBox(height: AppDimensions.paddingMedium),
                  _buildCheckoutButton(),
                  SizedBox(height: AppDimensions.paddingMedium),
                ],
              ),
            ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      title: const Text(
        'Cart',
        style: TextStyle(
          color: AppColors.black,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      actions: [
        Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingMedium),
          child: GestureDetector(
            onTap: () {
              // TODO: Remove all items
            },
            child: const Text(
              'Remove All',
              style: TextStyle(
                color: AppColors.grey,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 80, color: AppColors.grey),
          SizedBox(height: AppDimensions.paddingLarge),
          Text(
            AppStrings.emptyCart,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.grey,
            ),
          ),
          SizedBox(height: AppDimensions.paddingLarge),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingLarge,
                vertical: AppDimensions.paddingMedium,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
              ),
            ),
            child: const Text(
              'Continue Shopping',
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItemsList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
      itemCount: cartItems.length,
      itemBuilder: (context, index) {
        final cartItem = cartItems[index];
        return _buildCartItemCard(cartItem);
      },
    );
  }

  Widget _buildCartItemCard(CartItem cartItem) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.paddingMedium),
      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            child: Image.network(
              cartItem.product.image,
              width: 100,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: AppDimensions.paddingMedium),

          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cartItem.product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                SizedBox(height: AppDimensions.paddingSmall),
                Text(
                  'Size - ${cartItem.selectedSize}',
                  style: const TextStyle(fontSize: 12, color: AppColors.grey),
                ),
                SizedBox(height: AppDimensions.paddingXSmall),
                Text(
                  'Color - ${cartItem.selectedColor}',
                  style: const TextStyle(fontSize: 12, color: AppColors.grey),
                ),
                SizedBox(height: AppDimensions.paddingMedium),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${cartItem.product.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Quantity and Remove Controls
          Column(
            children: [
              GestureDetector(
                onTap: () {
                  // TODO: Increase quantity
                },
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                  ),
                  padding: const EdgeInsets.all(AppDimensions.paddingSmall),
                  child: const Icon(
                    Icons.add,
                    color: AppColors.white,
                    size: AppDimensions.iconMedium,
                  ),
                ),
              ),
              SizedBox(height: AppDimensions.paddingSmall),
              Text(
                '${cartItem.quantity}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: AppDimensions.paddingSmall),
              GestureDetector(
                onTap: () {
                  // TODO: Decrease quantity
                },
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                  ),
                  padding: const EdgeInsets.all(AppDimensions.paddingSmall),
                  child: const Icon(
                    Icons.remove,
                    color: AppColors.white,
                    size: AppDimensions.iconMedium,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPricingSummary() {
    final subtotal = cartItems.fold<double>(
      0,
      (sum, item) => sum + item.totalPrice,
    );
    const shippingCost = 8.00;
    const tax = 0.00;
    final total = subtotal + shippingCost + tax;

    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium,
      ),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
      ),
      child: Column(
        children: [
          _buildPricingRow(
            AppStrings.subtotal,
            '\$${subtotal.toStringAsFixed(2)}',
          ),
          SizedBox(height: AppDimensions.paddingMedium),
          _buildPricingRow(
            AppStrings.shippingCost,
            '\$${shippingCost.toStringAsFixed(2)}',
          ),
          SizedBox(height: AppDimensions.paddingMedium),
          _buildPricingRow(AppStrings.tax, '\$${tax.toStringAsFixed(2)}'),
          Divider(
            color: AppColors.greyMedium,
            thickness: 1,
            height: AppDimensions.paddingLarge,
          ),
          _buildPricingRow(
            AppStrings.total,
            '\$${total.toStringAsFixed(2)}',
            isBold: true,
          ),
        ],
      ),
    );
  }

  Widget _buildPricingRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 16 : 14,
            color: isBold ? AppColors.black : AppColors.grey,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 16 : 14,
            color: AppColors.black,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildCouponSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingMedium,
          vertical: AppDimensions.paddingMedium,
        ),
        decoration: BoxDecoration(
          color: AppColors.greyLight,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.card_giftcard_outlined,
              color: AppColors.success,
              size: AppDimensions.iconLarge,
            ),
            SizedBox(width: AppDimensions.paddingMedium),
            const Expanded(
              child: Text(
                'Enter Coupon Code',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                // TODO: Open coupon input
              },
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary,
                ),
                padding: const EdgeInsets.all(AppDimensions.paddingSmall),
                child: const Icon(
                  Icons.arrow_forward,
                  color: AppColors.white,
                  size: AppDimensions.iconMedium,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckoutButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingMedium,
      ),
      child: SizedBox(
        width: double.infinity,
        height: AppDimensions.buttonHeight,
        child: ElevatedButton(
          onPressed: () {
            // TODO: Proceed to checkout
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusXLarge),
            ),
          ),
          child: const Text(
            AppStrings.checkout,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
            ),
          ),
        ),
      ),
    );
  }
}
