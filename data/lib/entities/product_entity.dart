import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_entity.freezed.dart';
part 'product_entity.g.dart';

@freezed
class ProductEntity with _$ProductEntity {
  const factory ProductEntity({
    required int id,
    required String categoryId,
    required String name,
    required String description,
    String? imageUrl,
    required String unit,
    required double pricePerUnit,
    required int quantityAvailable,
    String? sku,
    String? barcode,
    required bool isActive,
    required bool inStock,
    String? brand,
    String? model,
    String? specifications,
    String? attributes,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? slug,
    required double discountPercentage,
    required double originalPrice,
  }) = _ProductEntity;

  factory ProductEntity.fromJson(Map<String, dynamic> json) =>
      _$ProductEntityFromJson(json);

  factory ProductEntity.fromSupabase(Map<String, dynamic> json) {
    return ProductEntity(
      id: json['id'] as int,
      categoryId: json['category_id']?.toString() ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      imageUrl: json['image_url'] as String?,
      unit: json['unit'] as String? ?? '',
      pricePerUnit: (json['price_per_unit'] as num?)?.toDouble() ?? 0.0,
      quantityAvailable: json['quantity_available'] as int? ?? 0,
      sku: json['sku'] as String?,
      barcode: json['barcode'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      inStock: json['in_stock'] as bool? ?? true,
      brand: json['brand'] as String?,
      model: json['model'] as String?,
      specifications: json['specifications']?.toString(),
      attributes: json['attributes']?.toString(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
      slug: json['slug'] as String?,
      discountPercentage:
          (json['discount_percentage'] as num?)?.toDouble() ?? 0.0,
      originalPrice: (json['original_price'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

/// Extension pentru a converti ProductEntity în Map pentru Supabase
extension ProductEntitySupabaseExtension on ProductEntity {
  Map<String, dynamic> toSupabase() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category_id': categoryId,
      'price_per_unit': pricePerUnit,
      'unit': unit,
      'quantity_available': quantityAvailable,
      'image_url': imageUrl,
      'sku': sku,
      'barcode': barcode,
      'is_active': isActive,
      'in_stock': inStock,
      'brand': brand,
      'model': model,
      'specifications': specifications,
      'attributes': attributes,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'slug': slug,
      'discount_percentage': discountPercentage,
      'original_price': originalPrice,
    };
  }
}
