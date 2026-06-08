import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../view_model/banner_view_model.dart';

class HomeBannerSection extends StatelessWidget {
  final BannerViewModel bannerProvider;

  const HomeBannerSection({
    super.key,
    required this.bannerProvider,
  });

  @override
  Widget build(BuildContext context) {
    if (bannerProvider.isLoading) {
      return Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Container(
          height: 178,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
          ),
        ),
      );
    }

    if (bannerProvider.banners.isEmpty) {
      return const SizedBox.shrink();
    }

    final banner = bannerProvider.banners.first;
    final title = banner.title.toString().trim();
    final subtitle = banner.subtitle.toString().trim();

    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: SizedBox(
        height: 178,
        width: double.infinity,
        child: Stack(
          children: [
            Image.network(
              banner.imageUrl,
              width: double.infinity,
              height: 178,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.black12,
                alignment: Alignment.center,
                child: const Icon(Icons.image, size: 40),
              ),
            ),
            Positioned(
              left: 18,
              top: 26,
              right: 170,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title.isNotEmpty)
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  if (subtitle.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color.fromARGB(216, 252, 249, 249),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}