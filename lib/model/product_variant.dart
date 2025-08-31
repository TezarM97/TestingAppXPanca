import 'package:json_annotation/json_annotation.dart';
part 'product_variant.g.dart';


@JsonSerializable()
class ProductVariant{

  @JsonKey(name: 'variant_id')
  final int? variantId;

  @JsonKey(name: 'product_id')
  final int? productId;

  @JsonKey(name: 'product_code')
  final String? productCode;

  @JsonKey(name: 'product_title')
  final String? productTitle;

  @JsonKey(name: 'variant_name')
  final String? variantName;

  @JsonKey(name: 'is_active')
  final int? isActive;

  @JsonKey(name: 'thumbnail')
  final String? thumbnail;

  @JsonKey(name: 'amount')
  final double? amount;

  @JsonKey(name: 'stock')
  final int? stock;

  ProductVariant({this.variantId, this.productId, this.productCode, this.productTitle, this.variantName, this.isActive, this.thumbnail, this.amount, this.stock});

  factory ProductVariant.fromJson(Map<String, dynamic> json) => _$ProductVariantFromJson(json);

  Map<String, dynamic> toJson() => _$ProductVariantToJson(this);
}