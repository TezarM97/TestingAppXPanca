// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_variant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************


ProductVariant _$ProductVariantFromJson(Map<String, dynamic> json) =>
    ProductVariant(
      variantId: json['variant_id'] as int?,
      productId: json['product_id'] as int?,
      productCode: json['product_code'] as String?,
      productTitle: json['product_title'] as String?,
      variantName: json['variant_name'] as String?,
      isActive: json['is_active'] as int?,
      thumbnail: json['thumbnail'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      stock: json['stock'] as int?,
    );

Map<String, dynamic> _$ProductVariantToJson(ProductVariant instance) =>
    <String, dynamic>{
      'variant_id': instance.variantId,
      'product_id': instance.productId,
      'product_code': instance.productCode,
      'product_title': instance.productTitle,
      'variant_name': instance.variantName,
      'is_active': instance.isActive,
      'thumbnail': instance.thumbnail,
      'amount': instance.amount,
      'stock': instance.stock,
    };
