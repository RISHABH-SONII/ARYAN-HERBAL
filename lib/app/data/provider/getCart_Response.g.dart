// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'getCart_Response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetCartResponse _$GetCartResponseFromJson(Map<String, dynamic> json) =>
    GetCartResponse(
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => CartData.fromJson(e as Map<String, dynamic>))
          .toList(),
      subTotalPrice: (json['sub_total_price'] as num?)?.toDouble(),
      totalItems: (json['total_items'] as num?)?.toInt(),
      netUnitTotalPrice: (json['net_unit_total_price'] as num?)?.toDouble(),
      totalVatPrice: (json['total_vat_price'] as num?)?.toDouble(),
      grossTotalPrice: (json['gross_total_price'] as num?)?.toInt(),
      status: json['status'] as bool?,
    );

Map<String, dynamic> _$GetCartResponseToJson(GetCartResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
      'total_items': instance.totalItems,
      'net_unit_total_price': instance.netUnitTotalPrice,
      'sub_total_price': instance.subTotalPrice,
      'total_vat_price': instance.totalVatPrice,
      'gross_total_price': instance.grossTotalPrice,
      'status': instance.status,
    };

CartData _$CartDataFromJson(Map<String, dynamic> json) => CartData(
      id: json['id'] as String?,
      image: json['image'] as String?,
      name: json['name'] as String?,
      price: json['price'],
      quantity: (json['quantity'] as num?)?.toInt(),
      vat: json['vat'] as String?,
      discount: json['discount'] as String?,
      unitPrice: json['unit_price'] as String?,
      categoryId: json['category_id'] as String?,
      taxRate: json['tax_rate'] == null
          ? null
          : TaxRate.fromJson(json['tax_rate'] as Map<String, dynamic>),
      taxMethod: json['tax_method'] as String?,
      tax: json['tax'] as String?,
      prTaxVal: (json['pr_tax_val'] as num?)?.toDouble(),
      prTaxRate: (json['pr_tax_rate'] as num?)?.toInt(),
      netUnitPrice: (json['net_unit_price'] as num?)?.toDouble(),
      grossTotal: (json['gross_total'] as num?)?.toInt(),
      pricePerProduct: (json['price_per_product'] as num?)?.toInt(),
      totalVat: (json['total_vat'] as num?)?.toInt(),
      noQuantityTaxVal: json['no_quanity_tax_val'],
      originalPrice: json['original_price'] as String?,
    );

Map<String, dynamic> _$CartDataToJson(CartData instance) => <String, dynamic>{
      'id': instance.id,
      'image': instance.image,
      'name': instance.name,
      'price': instance.price,
      'quantity': instance.quantity,
      'vat': instance.vat,
      'discount': instance.discount,
      'unit_price': instance.unitPrice,
      'category_id': instance.categoryId,
      'tax_rate': instance.taxRate,
      'tax_method': instance.taxMethod,
      'tax': instance.tax,
      'pr_tax_val': instance.prTaxVal,
      'pr_tax_rate': instance.prTaxRate,
      'net_unit_price': instance.netUnitPrice,
      'gross_total': instance.grossTotal,
      'price_per_product': instance.pricePerProduct,
      'total_vat': instance.totalVat,
      'no_quanity_tax_val': instance.noQuantityTaxVal,
      'original_price': instance.originalPrice,
    };

TaxRate _$TaxRateFromJson(Map<String, dynamic> json) => TaxRate(
      id: json['id'] as String?,
      name: json['name'] as String?,
      code: json['code'] as String?,
      rate: json['rate'] as String?,
      type: json['type'] as String?,
    );

Map<String, dynamic> _$TaxRateToJson(TaxRate instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'rate': instance.rate,
      'type': instance.type,
    };
