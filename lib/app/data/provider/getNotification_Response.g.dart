// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'getNotification_Response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetNotifications _$GetNotificationsFromJson(Map<String, dynamic> json) =>
    GetNotifications(
      status: json['status'] as bool?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => NotificationsData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GetNotificationsToJson(GetNotifications instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
    };

NotificationsData _$NotificationsDataFromJson(Map<String, dynamic> json) =>
    NotificationsData(
      id: json['id'] as String?,
      comment: json['comment'] as String?,
      date: json['date'] as String?,
      fromDate: json['from_date'] as String?,
      tillDate: json['till_date'] as String?,
      scope: json['scope'] as String?,
    );

Map<String, dynamic> _$NotificationsDataToJson(NotificationsData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'comment': instance.comment,
      'date': instance.date,
      'from_date': instance.fromDate,
      'till_date': instance.tillDate,
      'scope': instance.scope,
    };
