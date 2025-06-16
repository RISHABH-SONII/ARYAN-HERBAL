// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'getCustomer_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetCustomersResponse _$GetCustomersResponseFromJson(
        Map<String, dynamic> json) =>
    GetCustomersResponse(
      message: json['message'] as String?,
      status: json['status'] as bool?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => GetCustomersData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetCustomersResponseToJson(
        GetCustomersResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'data': instance.data,
    };

GetCustomersData _$GetCustomersDataFromJson(Map<String, dynamic> json) =>
    GetCustomersData(
      id: json['id'] as String?,
      company: json['company'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      city: json['city'] as String?,
      customerGroupName: json['customer_group_name'] as String?,
      vatNo: json['vat_no'] as String?,
      commission: json['commission'] as String?,
    );

Map<String, dynamic> _$GetCustomersDataToJson(GetCustomersData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'company': instance.company,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'city': instance.city,
      'customer_group_name': instance.customerGroupName,
      'vat_no': instance.vatNo,
      'commission': instance.commission,
    };
