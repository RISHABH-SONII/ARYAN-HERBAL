// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'getOrderHistory_Response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetOrderHistory _$GetOrderHistoryFromJson(Map<String, dynamic> json) =>
    GetOrderHistory(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => OrderHistoryData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetOrderHistoryToJson(GetOrderHistory instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

OrderHistoryData _$OrderHistoryDataFromJson(Map<String, dynamic> json) =>
    OrderHistoryData(
      id: json['id'] as String?,
      date: json['date'] as String?,
      referenceNo: json['reference_no'] as String?,
      biller: json['biller'] as String?,
      customer: json['customer'] as String?,
      supplier: json['supplier'] as String?,
      grandTotal: json['grand_total'] as String?,
      status: json['status'] as String?,
      totalItems: json['total_items'] as String?,
      invoice: json['invoice'] as String?,
    );

Map<String, dynamic> _$OrderHistoryDataToJson(OrderHistoryData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'reference_no': instance.referenceNo,
      'biller': instance.biller,
      'customer': instance.customer,
      'supplier': instance.supplier,
      'grand_total': instance.grandTotal,
      'status': instance.status,
      'total_items': instance.totalItems,
      'invoice': instance.invoice,
    };
