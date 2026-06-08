import 'package:car_rental_application/view_model/auth_view_model.dart';
import 'package:car_rental_application/view_model/banner_view_model.dart';
import 'package:car_rental_application/view_model/booking_view_model.dart';
import 'package:car_rental_application/view_model/brand_view_model.dart';
import 'package:car_rental_application/view_model/car_view_model.dart';
import 'package:car_rental_application/view_model/cart_view_model.dart';
import 'package:car_rental_application/view_model/my_booking_view_model.dart';
import 'package:car_rental_application/view_model/notification_view_model.dart';
import 'package:car_rental_application/view_model/payment_view_model.dart';
import 'package:car_rental_application/view_model/profile_view_model.dart';
import 'package:car_rental_application/view_model/wishlist_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'routes/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  final supabaseUrl = dotenv.env['SUPABASE_URL'];
  final supabaseKey = dotenv.env['SUPABASE_ANON_KEY'];

  if (supabaseUrl == null || supabaseKey == null) {
    throw Exception("Missing Supabase ENV variables");
  }

  await Supabase.initialize(url: supabaseUrl, anonKey: supabaseKey);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthViewModel>(
          create: (_) => AuthViewModel()),
        ChangeNotifierProvider<BannerViewModel>(
          create: (_) => BannerViewModel(),
        ),
        ChangeNotifierProvider<BrandViewModel>(
          create: (_) => BrandViewModel()),
        ChangeNotifierProvider<CarViewModel>(
          create: (_) => CarViewModel()),
        ChangeNotifierProvider<WishlistViewModel>(
          create: (_) => WishlistViewModel(),
        ),
        ChangeNotifierProvider<CartViewModel>(
          create: (_) => CartViewModel()),
        ChangeNotifierProvider<BookingViewModel>(
          create: (_) => BookingViewModel(),
        ),
        ChangeNotifierProvider<PaymentViewModel>(
          create: (_) => PaymentViewModel(),
        ),
        ChangeNotifierProvider<MyBookingViewModel>(
          create: (_) => MyBookingViewModel(),
        ),
        ChangeNotifierProvider<ProfileViewModel>(
          create: (_) => ProfileViewModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => NotificationViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.splash,
        routes: AppRoutes.routes,
      ),
    );
  }
}
