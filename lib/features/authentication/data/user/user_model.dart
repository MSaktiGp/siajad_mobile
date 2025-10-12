import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:siajad_mobile/features/focus/data/focus_model.dart';

part 'user_model.freezed.dart';

part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required String username,
    required String email,
    String? fullName,
    String? id,
    String? imageUrl,
    @JsonKey(includeFromJson: false, includeToJson: false)
    DetailModel? detail,
    @JsonKey(includeFromJson: false, includeToJson: false)
    FocusModel? focus,
    @JsonKey(includeFromJson: false, includeToJson: false)
    bool? isEmailVerified,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, Object?> json) =>
      _$UserModelFromJson(json);
}

@freezed
abstract class DetailModel with _$DetailModel {
  const factory DetailModel({
    required String fullName,
    required String university,
    required String major,
    required String semester,
    required List<String> usualStudySession,
    required List<String> usualStudyTime,
    required List<String> preferredStudyStyles,
    required List<String> oftenProcrastinate,
    required num targetGPA,
    required List<String> mainGoals,
    required List<String> desiredAIStyles,
    String? classScheduleUrl,
  }) = _DetailModel;

  factory DetailModel.fromJson(Map<String, Object?> json) =>
      _$DetailModelFromJson(json);
}

UserModel generateDummyUser() {
  return const UserModel(
    id: '1',
    username: 'Pak Budi Santoso',
    email: 'santoso@gmail.com',
    imageUrl:
        'https://images.unsplash.com/photo-1583195763986-0231686dcd43?fm=jpg',
  );
}
