import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../view_model/cart_view_model.dart';
import '../date_and_time/date_time_screen.dart';
import 'cart_item_card.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  static const double _feeCharge = 2000;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<CartViewModel>().loadCart();
    });
  }

  void _goToCheckout(CartViewModel cartVm) {
    if (cartVm.cartItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Your cart is empty'),
        ),
      );
      return;
    }

    final item = cartVm.cartItems.first;
    final double totalPrice = cartVm.totalPrice;
    final double rentCharge =
        totalPrice > _feeCharge ? totalPrice - _feeCharge : totalPrice;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DateTimeScreen(
          car: item.car,
          userId: null,
          planType: 'Cart',
          totalPrice: totalPrice,
          rentCharge: rentCharge,
          feeCharge: _feeCharge,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CartViewModel>(
      builder: (context, cartVm, child) {
        return Scaffold(
          backgroundColor: const Color(0xffF8F8F8),
          appBar: AppBar(
            backgroundColor: const Color(0xffF8F8F8),
            elevation: 0,
            automaticallyImplyLeading: false,
            title: const Text(
              'Cart',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 18),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Icon(
                      Icons.shopping_cart_outlined,
                      size: 34,
                      color: AppColors.primary,
                    ),
                    if (cartVm.cartCount > 0)
                      Positioned(
                        right: -8,
                        top: -8,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Colors.deepOrange,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${cartVm.cartCount}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          body: cartVm.isLoading
              ? const Center(child: CircularProgressIndicator())
              : cartVm.cartItems.isEmpty
                  ? const Center(
                      child: Text(
                        'Your cart is empty',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    )
                  : Column(
                      children: [
                        Expanded(
                          child: ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                            itemCount: cartVm.cartItems.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 18),
                            itemBuilder: (context, index) {
                              final item = cartVm.cartItems[index];

                              return CartItemCard(
                                cartItem: item,
                                onRemove: () async {
                                  await cartVm.removeFromCart(item.car.id);
                                },
                                onIncrease: () async {
                                  await cartVm.increaseQuantity(item.car.id);
                                },
                                onDecrease: () async {
                                  await cartVm.decreaseQuantity(item.car.id);
                                },
                              );
                            },
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(28),
                            ),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  const Text(
                                    'Total:',
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.grey,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    '₹${cartVm.totalPrice.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: ElevatedButton(
                                  onPressed: () => _goToCheckout(cartVm),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                  ),
                                  child: const Text(
                                    'Checkout',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
        );
      },
    );
  }
}