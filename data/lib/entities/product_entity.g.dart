// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductEntityImpl _$$ProductEntityImplFromJson(Map<String, dynamic> json) =>
    _$ProductEntityImpl(
      id: (json['id'] as num).toInt(),
      categoryId: json['categoryId'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String?,
      unit: json['unit'] as String,
      pricePerUnit: (json['pricePerUnit'] as num).toDouble(),
      quantityAvailable: (json['quantityAvailable'] as num).toInt(),
      sku: json['sku'] as String?,
      barcode: json['barcode'] as String?,
      isActive: json['isActive'] as bool,
      inStock: json['inStock'] as bool,
      brand: json['brand'] as String?,
      model: json['model'] as String?,
      specifications: json['specifications'] as String?,
      attributes: json['attributes'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      slug: json['slug'] as String?,
      discountPercentage: (json['discountPercentage'] as num).toDouble(),
      originalPrice: (json['originalPrice'] as num).toDouble(),
    );

Map<String, dynamic> _$$ProductEntityImplToJson(_$ProductEntityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'categoryId': instance.categoryId,
      'name': instance.name,
      'description': instance.description,
      if (instance.imageUrl case final value?) 'imageUrl': value,
      'unit': instance.unit,
      'pricePerUnit': instance.pricePerUnit,
      'quantityAvailable': instance.quantityAvailable,
      if (instance.sku case final value?) 'sku': value,
      if (instance.barcode case final value?) 'barcode': value,
      'isActive': instance.isActive,
      'inStock': instance.inStock,
      if (instance.brand case final value?) 'brand': value,
      if (instance.model case final value?) 'model': value,
      if (instance.specifications case final value?) 'specifications': value,
      if (instance.attributes case final value?) 'attributes': value,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      if (instance.slug case final value?) 'slug': value,
      'discountPercentage': instance.discountPercentage,
      'originalPrice': instance.originalPrice,
    };
