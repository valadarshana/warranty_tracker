// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductDto _$ProductDtoFromJson(Map<String, dynamic> json) => ProductDto(
  id: json['id'] as String,
  productName: json['productName'] as String,
  category: json['category'] as String?,
  purchaseDate: json['purchaseDate'] as String,
  warrantyExpiryDate: json['warrantyExpiryDate'] as String,
  billImagePath: json['billImagePath'] as String,
  description: json['description'] as String?,
  sellerName: json['sellerName'] as String?,
  purchasePrice: (json['purchasePrice'] as num?)?.toDouble(),
  createdAt: json['createdAt'] as String,
  updatedAt: json['updatedAt'] as String,
);

Map<String, dynamic> _$ProductDtoToJson(ProductDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productName': instance.productName,
      'category': instance.category,
      'purchaseDate': instance.purchaseDate,
      'warrantyExpiryDate': instance.warrantyExpiryDate,
      'billImagePath': instance.billImagePath,
      'description': instance.description,
      'sellerName': instance.sellerName,
      'purchasePrice': instance.purchasePrice,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
