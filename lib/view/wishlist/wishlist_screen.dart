import 'package:flutter/material.dart';
import 'widgets/wishlist_appbar.dart';
import 'widgets/wishlist_body.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xffF5F5F5),
      appBar: WishlistAppBar(),
      body: WishlistBody(),
    );
  }
}