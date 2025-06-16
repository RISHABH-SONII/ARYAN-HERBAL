// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'getProductDetails_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetProductsDetailsResponse _$GetProductsDetailsResponseFromJson(
        Map<String, dynamic> json) =>
    GetProductsDetailsResponse(
      message: json['message'] as String?,
      status: json['status'] as bool?,
      data: json['data'] == null
          ? null
          : ProductsDetailsData.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetProductsDetailsResponseToJson(
        GetProductsDetailsResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };

ProductsDetailsData _$ProductsDetailsDataFromJson(Map<String, dynamic> json) =>
    ProductsDetailsData(
      product: json['product'] == null
          ? null
          : Product.fromJson(json['product'] as Map<String, dynamic>),
      images: (json['images'] as List<dynamic>?)
          ?.map((e) => ProductImages.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProductsDetailsDataToJson(
        ProductsDetailsData instance) =>
    <String, dynamic>{
      'product': instance.product,
      'images': instance.images,
    };

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
      id: json['id'] as String?,
      name: json['name'] as String?,
      price: json['price'] as String?,
      availability: json['availability'] as String?,
      details: json['details'] as String?,
      quantity: (json['quantity'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ProductToJson(Product instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'availability': instance.availability,
      'details': instance.details,
      'quantity': instance.quantity,
    };

ProductImages _$ProductImagesFromJson(Map<String, dynamic> json) =>
    ProductImages(
      id: json['id'] as String?,
      productId: json['product_id'] as String?,
      photo: json['photo'] as String?,
    );

Map<String, dynamic> _$ProductImagesToJson(ProductImages instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_id': instance.productId,
      'photo': instance.photo,
    };
