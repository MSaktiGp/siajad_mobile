import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    String? id,
    required String name,
    String? imageUrl,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, Object?> json) => _$UserModelFromJson(json);
}

UserModel generateDummyUser() {
  return UserModel(
    id: '1',
    name: 'Pak Budi Santoso',
    imageUrl: 'https://images.unsplash.com/photo-1583195763986-0231686dcd43?fm=jpg',
  );
}