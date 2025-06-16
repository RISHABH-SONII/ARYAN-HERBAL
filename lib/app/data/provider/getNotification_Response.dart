import 'package:json_annotation/json_annotation.dart';

part 'getNotification_Response.g.dart';

@JsonSerializable()
class GetNotifications {
  bool? status;
  String? message;
  List<NotificationsData>? data;

  GetNotifications({this.status, this.message, this.data});

  factory GetNotifications.fromJson(Map<String, dynamic> json) => _$GetNotificationsFromJson(json);

  Map<String, dynamic> toJson() => _$GetNotificationsToJson(this);
}

@JsonSerializable()
class NotificationsData {
  String? id;
  String? comment;
  String? date;
  @JsonKey(name: 'from_date')
  String? fromDate;
  @JsonKey(name: 'till_date')
  String? tillDate;
  String? scope;

  NotificationsData({this.id, this.comment, this.date, this.fromDate, this.tillDate, this.scope});

  factory NotificationsData.fromJson(Map<String, dynamic> json) => _$NotificationsDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationsDataToJson(this);
}
