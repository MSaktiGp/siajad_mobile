import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:siajad_mobile/util/timestamp_converter.dart';

part 'focus_model.freezed.dart';

part 'focus_model.g.dart';

@freezed
abstract class FocusModel with _$FocusModel {
  const factory FocusModel({
    required bool focusMode,
    required bool blockApp,
    required bool enableMusic,
    required bool isCountdown,
  }) = _FocusModel;

  factory FocusModel.fromJson(Map<String, Object?> json) =>
      _$FocusModelFromJson(json);
}

@freezed
abstract class SessionModel with _$SessionModel {
  const factory SessionModel({
    @TimestampConverter() required DateTime date,
    required int focusedSeconds,
    required String uid,
  }) = _SessionModel;

  factory SessionModel.fromJson(Map<String, Object?> json) =>
      _$SessionModelFromJson(json);
}