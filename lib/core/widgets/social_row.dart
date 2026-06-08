import 'package:car_rental_application/view_model/auth_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_images.dart';

class SocialRow extends StatelessWidget {
  const SocialRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        /// 🔵 GOOGLE
        _socialIcon(
          context,
          AppImages.google,
          onTap: () async {
            final authVM =
                Provider.of<AuthViewModel>(context, listen: false);
            await authVM.loginWithGoogle();
          },
        ),

        /// 🔵 FACEBOOK
        _socialIcon(
          context,
          AppImages.facebook,
          onTap: () async {
            // TODO: Facebook login
          },
        ),

        /// 🍎 APPLE
        _socialIcon(
          context,
          AppImages.apple,
          onTap: () async {
            // TODO: Apple login
          },
        ),
      ],
    );
  }

  /// 🔹 SOCIAL ICON WIDGET (FIXED)
  Widget _socialIcon(
    BuildContext context,
    String path, {
    required Future<void> Function() onTap, // ✅ FIXED HERE
  }) {
    return GestureDetector(
      onTap: () async {
        await onTap(); // ✅ HANDLE ASYNC
      },
      child: Container(
        height: 50,
        width: 50,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
            ),
          ],
        ),
        child: Image.asset(path),
      ),
    );
  }
}