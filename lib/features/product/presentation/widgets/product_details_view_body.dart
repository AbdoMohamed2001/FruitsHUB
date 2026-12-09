import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/cubits/products_cubit/products_cubit.dart';
import '../../../../core/entities/product_entity.dart';
import '../../../home/presentation/widgets/favourite_button.dart';
import '../../../reviews/presentation/widgets/product_reviews_section.dart';
import 'product_details/expandable_description.dart';
import 'product_details/product_color_selector.dart';
import 'product_details/product_details_top_bar.dart';
import 'product_details/product_name_price_row.dart';
import 'product_details/product_size_selector.dart';
import 'product_image_carousel.dart';

class ProductDetailsViewBody extends StatefulWidget {
  const ProductDetailsViewBody({super.key, required this.productEntity});

  final ProductEntity productEntity;

  @override
  State<ProductDetailsViewBody> createState() => _ProductDetailsViewBodyState();
}

class _ProductDetailsViewBodyState extends State<ProductDetailsViewBody> {
  String? _selectedColor;
  String? _selectedSize;

  ProductEntity get _product => widget.productEntity;

  /// The chosen colour's photo when it has one, otherwise all product photos.
  List<String> get _images {
    final colorImage = _product.colorImages[_selectedColor];
    if (colorImage != null) return [colorImage];
    if (_product.images.isNotEmpty) return _product.images;
    final single = _product.imageUrl;
    return single == null ? const [] : [single];
  }

  @override
  Widget build(BuildContext context) {
    final hasColors = _product.colors.isNotEmpty;
    final hasSizes = _product.sizes.isNotEmpty;
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          const ProductDetailsTopBar(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: ProductImageCarousel(
                      // New key per colour restarts the carousel on change.
                      key: ValueKey(_selectedColor),
                      images: _images,
                      topEnd: _hasProductsCubit(context)
                          ? FavouriteButton(
                              productEntity: _product,
                              size: 20,
                              backgroundColor: const Color(0xffF1F1F1),
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ProductNamePriceRow(product: _product),
                  if (_product.description.trim().isNotEmpty) ...[
                    const SizedBox(height: 12),
                    ExpandableDescription(text: _product.description),
                  ],
                  if (hasColors) ...[
                    const SizedBox(height: 18),
                    ProductColorSelector(
                      colors: _product.colors,
                      selected: _selectedColor,
                      onSelected: (c) => setState(() => _selectedColor = c),
                    ),
                  ],
                  if (hasSizes) ...[
                    const SizedBox(height: 16),
                    ProductSizeSelector(
                      sizes: _product.sizes,
                      selected: _selectedSize ?? _product.sizes.first,
                      onSelected: (s) => setState(() => _selectedSize = s),
                    ),
                  ],
                  const SizedBox(height: 24),
                  ProductReviewsSection(productId: _product.uniqueId),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static bool _hasProductsCubit(BuildContext context) {
    try {
      context.read<ProductsCubit>();
      return true;
    } catch (_) {
      return false;
    }
  }
}
