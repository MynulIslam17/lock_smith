import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CustomCachedImage extends StatelessWidget {
  final String imageUrl;
  final double? height;
  final double? width;
  final double borderRadius;
  final bool isCircle;
  final BoxFit fit;

  const CustomCachedImage({
    super.key,
    required this.imageUrl,
    this.height,
    this.width,
    this.borderRadius = 12.0,
    this.isCircle = false,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    // Determine if the string is a local asset or a network URL
    final bool isAsset = imageUrl.startsWith('assets/');

    return ClipRRect(
      borderRadius: BorderRadius.circular(isCircle ? 1000 : borderRadius),
      child: isAsset
          ? Image.asset(
        imageUrl,
        height: height,
        width: width,
        fit: fit,
        // Error handling for assets (e.g., file not found)
        errorBuilder: (context, error, stackTrace) => _buildErrorWidget(),
      )
          : CachedNetworkImage(
        imageUrl: imageUrl,
        height: height,
        width: width,
        fit: fit,
        placeholder: (context, url) => _buildPlaceholder(),
        errorWidget: (context, url, error) => _buildErrorWidget(),
      ),
    );
  }

  // Helper for Shimmer placeholder
  Widget _buildPlaceholder() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        height: height,
        width: width,
        color: Colors.white,
      ),
    );
  }

  // Helper for Error widget
  Widget _buildErrorWidget() {
    return Container(
      height: height,
      width: width,
      color: Colors.grey[200],
      child: const Icon(Icons.broken_image, color: Colors.grey),
    );
  }
}