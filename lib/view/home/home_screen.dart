import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_model/auth_view_model.dart';
import '../../view_model/banner_view_model.dart';
import '../../view_model/brand_view_model.dart';
import '../../view_model/car_view_model.dart';
import '../../view_model/wishlist_view_model.dart';
import '../../view_model/notification_view_model.dart';

import '../inbox/inbox_screen.dart';

import 'widgets/available/available_cars_section.dart';
import 'widgets/details/home_banner_section.dart';
import 'widgets/brands/home_brand_section.dart';
import 'widgets/details/home_header_section.dart';
import 'widgets/details/home_search_section.dart';
import 'widgets/popular/popular_cars_section.dart';
import 'widgets/details/search_result.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  bool _didLoadData = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_didLoadData) {
      _didLoadData = true;
      _loadHomeData();
    }
  }

  Future<void> _loadHomeData() async {
    final bannerVm = context.read<BannerViewModel>();
    final authVm = context.read<AuthViewModel>();
    final brandVm = context.read<BrandViewModel>();
    final carVm = context.read<CarViewModel>();
    final wishlistVm = context.read<WishlistViewModel>();
    final notificationVm = context.read<NotificationViewModel>();

    await Future.wait([
      bannerVm.getBanners(),
      authVm.getUser(),
      brandVm.getBrands(),
      carVm.fetchPopularCars(),
      carVm.fetchAvailableCars(),
      carVm.fetchAllCars(),
      wishlistVm.loadWishlistIds(),
      notificationVm.fetchNotifications(),
    ]);
  }

  Future<void> openInboxScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const InboxScreen(),
      ),
    );

    if (!mounted) return;

    await context
        .read<NotificationViewModel>()
        .markNotificationsAsSeen();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthViewModel>();
    final bannerProvider = context.watch<BannerViewModel>();
    final brandProvider = context.watch<BrandViewModel>();
    final carProvider = context.watch<CarViewModel>();
    final notificationProvider = context.watch<NotificationViewModel>();

    return Scaffold(
      backgroundColor: const Color(0xffF8F8F8),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeaderSection(
                userName: authProvider.userName ?? 'User',
              ),

              const SizedBox(height: 22),

              HomeSearchSection(
                controller: _searchController,
                unreadCount: notificationProvider.unreadCount,
                onQueryChanged: (query) {
                  context.read<CarViewModel>().searchCars(query);
                },
                onNotificationTap: openInboxScreen,
              ),

              const SizedBox(height: 18),

              if (carProvider.isSearching)
                SearchResultSection(
                  carProvider: carProvider,
                )
              else ...[
                HomeBannerSection(
                  bannerProvider: bannerProvider,
                ),

                const SizedBox(height: 24),

                HomeBrandSection(
                  brandProvider: brandProvider,
                  carProvider: carProvider,
                ),

                const SizedBox(height: 28),

                const PopularCarsSection(),

                const SizedBox(height: 28),

                const AvailableCarsSection(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}