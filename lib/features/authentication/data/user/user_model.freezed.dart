// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModel {

 String get username; String get email; String? get fullName; String? get id; String? get imageUrl;@JsonKey(includeFromJson: false, includeToJson: false) DetailModel? get detail;@JsonKey(includeFromJson: false, includeToJson: false) FocusModel? get focus;@JsonKey(includeFromJson: false, includeToJson: false) bool? get isEmailVerified;
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModelCopyWith<UserModel> get copyWith => _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModel&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.id, id) || other.id == id)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.focus, focus) || other.focus == focus)&&(identical(other.isEmailVerified, isEmailVerified) || other.isEmailVerified == isEmailVerified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,username,email,fullName,id,imageUrl,detail,focus,isEmailVerified);

@override
String toString() {
  return 'UserModel(username: $username, email: $email, fullName: $fullName, id: $id, imageUrl: $imageUrl, detail: $detail, focus: $focus, isEmailVerified: $isEmailVerified)';
}


}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res>  {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) = _$UserModelCopyWithImpl;
@useResult
$Res call({
 String username, String email, String? fullName, String? id, String? imageUrl,@JsonKey(includeFromJson: false, includeToJson: false) DetailModel? detail,@JsonKey(includeFromJson: false, includeToJson: false) FocusModel? focus,@JsonKey(includeFromJson: false, includeToJson: false) bool? isEmailVerified
});


$DetailModelCopyWith<$Res>? get detail;$FocusModelCopyWith<$Res>? get focus;

}
/// @nodoc
class _$UserModelCopyWithImpl<$Res>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? username = null,Object? email = null,Object? fullName = freezed,Object? id = freezed,Object? imageUrl = freezed,Object? detail = freezed,Object? focus = freezed,Object? isEmailVerified = freezed,}) {
  return _then(_self.copyWith(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as DetailModel?,focus: freezed == focus ? _self.focus : focus // ignore: cast_nullable_to_non_nullable
as FocusModel?,isEmailVerified: freezed == isEmailVerified ? _self.isEmailVerified : isEmailVerified // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetailModelCopyWith<$Res>? get detail {
    if (_self.detail == null) {
    return null;
  }

  return $DetailModelCopyWith<$Res>(_self.detail!, (value) {
    return _then(_self.copyWith(detail: value));
  });
}/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FocusModelCopyWith<$Res>? get focus {
    if (_self.focus == null) {
    return null;
  }

  return $FocusModelCopyWith<$Res>(_self.focus!, (value) {
    return _then(_self.copyWith(focus: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModel value)  $default,){
final _that = this;
switch (_that) {
case _UserModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String username,  String email,  String? fullName,  String? id,  String? imageUrl, @JsonKey(includeFromJson: false, includeToJson: false)  DetailModel? detail, @JsonKey(includeFromJson: false, includeToJson: false)  FocusModel? focus, @JsonKey(includeFromJson: false, includeToJson: false)  bool? isEmailVerified)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.username,_that.email,_that.fullName,_that.id,_that.imageUrl,_that.detail,_that.focus,_that.isEmailVerified);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String username,  String email,  String? fullName,  String? id,  String? imageUrl, @JsonKey(includeFromJson: false, includeToJson: false)  DetailModel? detail, @JsonKey(includeFromJson: false, includeToJson: false)  FocusModel? focus, @JsonKey(includeFromJson: false, includeToJson: false)  bool? isEmailVerified)  $default,) {final _that = this;
switch (_that) {
case _UserModel():
return $default(_that.username,_that.email,_that.fullName,_that.id,_that.imageUrl,_that.detail,_that.focus,_that.isEmailVerified);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String username,  String email,  String? fullName,  String? id,  String? imageUrl, @JsonKey(includeFromJson: false, includeToJson: false)  DetailModel? detail, @JsonKey(includeFromJson: false, includeToJson: false)  FocusModel? focus, @JsonKey(includeFromJson: false, includeToJson: false)  bool? isEmailVerified)?  $default,) {final _that = this;
switch (_that) {
case _UserModel() when $default != null:
return $default(_that.username,_that.email,_that.fullName,_that.id,_that.imageUrl,_that.detail,_that.focus,_that.isEmailVerified);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModel implements UserModel {
  const _UserModel({required this.username, required this.email, this.fullName, this.id, this.imageUrl, @JsonKey(includeFromJson: false, includeToJson: false) this.detail, @JsonKey(includeFromJson: false, includeToJson: false) this.focus, @JsonKey(includeFromJson: false, includeToJson: false) this.isEmailVerified});
  factory _UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

@override final  String username;
@override final  String email;
@override final  String? fullName;
@override final  String? id;
@override final  String? imageUrl;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  DetailModel? detail;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  FocusModel? focus;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  bool? isEmailVerified;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModelCopyWith<_UserModel> get copyWith => __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModel&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.id, id) || other.id == id)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.focus, focus) || other.focus == focus)&&(identical(other.isEmailVerified, isEmailVerified) || other.isEmailVerified == isEmailVerified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,username,email,fullName,id,imageUrl,detail,focus,isEmailVerified);

@override
String toString() {
  return 'UserModel(username: $username, email: $email, fullName: $fullName, id: $id, imageUrl: $imageUrl, detail: $detail, focus: $focus, isEmailVerified: $isEmailVerified)';
}


}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res> implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(_UserModel value, $Res Function(_UserModel) _then) = __$UserModelCopyWithImpl;
@override @useResult
$Res call({
 String username, String email, String? fullName, String? id, String? imageUrl,@JsonKey(includeFromJson: false, includeToJson: false) DetailModel? detail,@JsonKey(includeFromJson: false, includeToJson: false) FocusModel? focus,@JsonKey(includeFromJson: false, includeToJson: false) bool? isEmailVerified
});


@override $DetailModelCopyWith<$Res>? get detail;@override $FocusModelCopyWith<$Res>? get focus;

}
/// @nodoc
class __$UserModelCopyWithImpl<$Res>
    implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? username = null,Object? email = null,Object? fullName = freezed,Object? id = freezed,Object? imageUrl = freezed,Object? detail = freezed,Object? focus = freezed,Object? isEmailVerified = freezed,}) {
  return _then(_UserModel(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: freezed == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String?,id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as DetailModel?,focus: freezed == focus ? _self.focus : focus // ignore: cast_nullable_to_non_nullable
as FocusModel?,isEmailVerified: freezed == isEmailVerified ? _self.isEmailVerified : isEmailVerified // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetailModelCopyWith<$Res>? get detail {
    if (_self.detail == null) {
    return null;
  }

  return $DetailModelCopyWith<$Res>(_self.detail!, (value) {
    return _then(_self.copyWith(detail: value));
  });
}/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FocusModelCopyWith<$Res>? get focus {
    if (_self.focus == null) {
    return null;
  }

  return $FocusModelCopyWith<$Res>(_self.focus!, (value) {
    return _then(_self.copyWith(focus: value));
  });
}
}


/// @nodoc
mixin _$DetailModel {

 String get fullName; String get university; String get major; String get semester; List<String> get usualStudySession; List<String> get usualStudyTime; List<String> get preferredStudyStyles; List<String> get oftenProcrastinate; num get targetGPA; List<String> get mainGoals; List<String> get desiredAIStyles; String? get classScheduleUrl;
/// Create a copy of DetailModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailModelCopyWith<DetailModel> get copyWith => _$DetailModelCopyWithImpl<DetailModel>(this as DetailModel, _$identity);

  /// Serializes this DetailModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailModel&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.university, university) || other.university == university)&&(identical(other.major, major) || other.major == major)&&(identical(other.semester, semester) || other.semester == semester)&&const DeepCollectionEquality().equals(other.usualStudySession, usualStudySession)&&const DeepCollectionEquality().equals(other.usualStudyTime, usualStudyTime)&&const DeepCollectionEquality().equals(other.preferredStudyStyles, preferredStudyStyles)&&const DeepCollectionEquality().equals(other.oftenProcrastinate, oftenProcrastinate)&&(identical(other.targetGPA, targetGPA) || other.targetGPA == targetGPA)&&const DeepCollectionEquality().equals(other.mainGoals, mainGoals)&&const DeepCollectionEquality().equals(other.desiredAIStyles, desiredAIStyles)&&(identical(other.classScheduleUrl, classScheduleUrl) || other.classScheduleUrl == classScheduleUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fullName,university,major,semester,const DeepCollectionEquality().hash(usualStudySession),const DeepCollectionEquality().hash(usualStudyTime),const DeepCollectionEquality().hash(preferredStudyStyles),const DeepCollectionEquality().hash(oftenProcrastinate),targetGPA,const DeepCollectionEquality().hash(mainGoals),const DeepCollectionEquality().hash(desiredAIStyles),classScheduleUrl);

@override
String toString() {
  return 'DetailModel(fullName: $fullName, university: $university, major: $major, semester: $semester, usualStudySession: $usualStudySession, usualStudyTime: $usualStudyTime, preferredStudyStyles: $preferredStudyStyles, oftenProcrastinate: $oftenProcrastinate, targetGPA: $targetGPA, mainGoals: $mainGoals, desiredAIStyles: $desiredAIStyles, classScheduleUrl: $classScheduleUrl)';
}


}

/// @nodoc
abstract mixin class $DetailModelCopyWith<$Res>  {
  factory $DetailModelCopyWith(DetailModel value, $Res Function(DetailModel) _then) = _$DetailModelCopyWithImpl;
@useResult
$Res call({
 String fullName, String university, String major, String semester, List<String> usualStudySession, List<String> usualStudyTime, List<String> preferredStudyStyles, List<String> oftenProcrastinate, num targetGPA, List<String> mainGoals, List<String> desiredAIStyles, String? classScheduleUrl
});




}
/// @nodoc
class _$DetailModelCopyWithImpl<$Res>
    implements $DetailModelCopyWith<$Res> {
  _$DetailModelCopyWithImpl(this._self, this._then);

  final DetailModel _self;
  final $Res Function(DetailModel) _then;

/// Create a copy of DetailModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fullName = null,Object? university = null,Object? major = null,Object? semester = null,Object? usualStudySession = null,Object? usualStudyTime = null,Object? preferredStudyStyles = null,Object? oftenProcrastinate = null,Object? targetGPA = null,Object? mainGoals = null,Object? desiredAIStyles = null,Object? classScheduleUrl = freezed,}) {
  return _then(_self.copyWith(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,university: null == university ? _self.university : university // ignore: cast_nullable_to_non_nullable
as String,major: null == major ? _self.major : major // ignore: cast_nullable_to_non_nullable
as String,semester: null == semester ? _self.semester : semester // ignore: cast_nullable_to_non_nullable
as String,usualStudySession: null == usualStudySession ? _self.usualStudySession : usualStudySession // ignore: cast_nullable_to_non_nullable
as List<String>,usualStudyTime: null == usualStudyTime ? _self.usualStudyTime : usualStudyTime // ignore: cast_nullable_to_non_nullable
as List<String>,preferredStudyStyles: null == preferredStudyStyles ? _self.preferredStudyStyles : preferredStudyStyles // ignore: cast_nullable_to_non_nullable
as List<String>,oftenProcrastinate: null == oftenProcrastinate ? _self.oftenProcrastinate : oftenProcrastinate // ignore: cast_nullable_to_non_nullable
as List<String>,targetGPA: null == targetGPA ? _self.targetGPA : targetGPA // ignore: cast_nullable_to_non_nullable
as num,mainGoals: null == mainGoals ? _self.mainGoals : mainGoals // ignore: cast_nullable_to_non_nullable
as List<String>,desiredAIStyles: null == desiredAIStyles ? _self.desiredAIStyles : desiredAIStyles // ignore: cast_nullable_to_non_nullable
as List<String>,classScheduleUrl: freezed == classScheduleUrl ? _self.classScheduleUrl : classScheduleUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DetailModel].
extension DetailModelPatterns on DetailModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetailModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetailModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetailModel value)  $default,){
final _that = this;
switch (_that) {
case _DetailModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetailModel value)?  $default,){
final _that = this;
switch (_that) {
case _DetailModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fullName,  String university,  String major,  String semester,  List<String> usualStudySession,  List<String> usualStudyTime,  List<String> preferredStudyStyles,  List<String> oftenProcrastinate,  num targetGPA,  List<String> mainGoals,  List<String> desiredAIStyles,  String? classScheduleUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetailModel() when $default != null:
return $default(_that.fullName,_that.university,_that.major,_that.semester,_that.usualStudySession,_that.usualStudyTime,_that.preferredStudyStyles,_that.oftenProcrastinate,_that.targetGPA,_that.mainGoals,_that.desiredAIStyles,_that.classScheduleUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fullName,  String university,  String major,  String semester,  List<String> usualStudySession,  List<String> usualStudyTime,  List<String> preferredStudyStyles,  List<String> oftenProcrastinate,  num targetGPA,  List<String> mainGoals,  List<String> desiredAIStyles,  String? classScheduleUrl)  $default,) {final _that = this;
switch (_that) {
case _DetailModel():
return $default(_that.fullName,_that.university,_that.major,_that.semester,_that.usualStudySession,_that.usualStudyTime,_that.preferredStudyStyles,_that.oftenProcrastinate,_that.targetGPA,_that.mainGoals,_that.desiredAIStyles,_that.classScheduleUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fullName,  String university,  String major,  String semester,  List<String> usualStudySession,  List<String> usualStudyTime,  List<String> preferredStudyStyles,  List<String> oftenProcrastinate,  num targetGPA,  List<String> mainGoals,  List<String> desiredAIStyles,  String? classScheduleUrl)?  $default,) {final _that = this;
switch (_that) {
case _DetailModel() when $default != null:
return $default(_that.fullName,_that.university,_that.major,_that.semester,_that.usualStudySession,_that.usualStudyTime,_that.preferredStudyStyles,_that.oftenProcrastinate,_that.targetGPA,_that.mainGoals,_that.desiredAIStyles,_that.classScheduleUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetailModel implements DetailModel {
  const _DetailModel({required this.fullName, required this.university, required this.major, required this.semester, required final  List<String> usualStudySession, required final  List<String> usualStudyTime, required final  List<String> preferredStudyStyles, required final  List<String> oftenProcrastinate, required this.targetGPA, required final  List<String> mainGoals, required final  List<String> desiredAIStyles, this.classScheduleUrl}): _usualStudySession = usualStudySession,_usualStudyTime = usualStudyTime,_preferredStudyStyles = preferredStudyStyles,_oftenProcrastinate = oftenProcrastinate,_mainGoals = mainGoals,_desiredAIStyles = desiredAIStyles;
  factory _DetailModel.fromJson(Map<String, dynamic> json) => _$DetailModelFromJson(json);

@override final  String fullName;
@override final  String university;
@override final  String major;
@override final  String semester;
 final  List<String> _usualStudySession;
@override List<String> get usualStudySession {
  if (_usualStudySession is EqualUnmodifiableListView) return _usualStudySession;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_usualStudySession);
}

 final  List<String> _usualStudyTime;
@override List<String> get usualStudyTime {
  if (_usualStudyTime is EqualUnmodifiableListView) return _usualStudyTime;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_usualStudyTime);
}

 final  List<String> _preferredStudyStyles;
@override List<String> get preferredStudyStyles {
  if (_preferredStudyStyles is EqualUnmodifiableListView) return _preferredStudyStyles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_preferredStudyStyles);
}

 final  List<String> _oftenProcrastinate;
@override List<String> get oftenProcrastinate {
  if (_oftenProcrastinate is EqualUnmodifiableListView) return _oftenProcrastinate;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_oftenProcrastinate);
}

@override final  num targetGPA;
 final  List<String> _mainGoals;
@override List<String> get mainGoals {
  if (_mainGoals is EqualUnmodifiableListView) return _mainGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_mainGoals);
}

 final  List<String> _desiredAIStyles;
@override List<String> get desiredAIStyles {
  if (_desiredAIStyles is EqualUnmodifiableListView) return _desiredAIStyles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_desiredAIStyles);
}

@override final  String? classScheduleUrl;

/// Create a copy of DetailModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetailModelCopyWith<_DetailModel> get copyWith => __$DetailModelCopyWithImpl<_DetailModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetailModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailModel&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.university, university) || other.university == university)&&(identical(other.major, major) || other.major == major)&&(identical(other.semester, semester) || other.semester == semester)&&const DeepCollectionEquality().equals(other._usualStudySession, _usualStudySession)&&const DeepCollectionEquality().equals(other._usualStudyTime, _usualStudyTime)&&const DeepCollectionEquality().equals(other._preferredStudyStyles, _preferredStudyStyles)&&const DeepCollectionEquality().equals(other._oftenProcrastinate, _oftenProcrastinate)&&(identical(other.targetGPA, targetGPA) || other.targetGPA == targetGPA)&&const DeepCollectionEquality().equals(other._mainGoals, _mainGoals)&&const DeepCollectionEquality().equals(other._desiredAIStyles, _desiredAIStyles)&&(identical(other.classScheduleUrl, classScheduleUrl) || other.classScheduleUrl == classScheduleUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,fullName,university,major,semester,const DeepCollectionEquality().hash(_usualStudySession),const DeepCollectionEquality().hash(_usualStudyTime),const DeepCollectionEquality().hash(_preferredStudyStyles),const DeepCollectionEquality().hash(_oftenProcrastinate),targetGPA,const DeepCollectionEquality().hash(_mainGoals),const DeepCollectionEquality().hash(_desiredAIStyles),classScheduleUrl);

@override
String toString() {
  return 'DetailModel(fullName: $fullName, university: $university, major: $major, semester: $semester, usualStudySession: $usualStudySession, usualStudyTime: $usualStudyTime, preferredStudyStyles: $preferredStudyStyles, oftenProcrastinate: $oftenProcrastinate, targetGPA: $targetGPA, mainGoals: $mainGoals, desiredAIStyles: $desiredAIStyles, classScheduleUrl: $classScheduleUrl)';
}


}

/// @nodoc
abstract mixin class _$DetailModelCopyWith<$Res> implements $DetailModelCopyWith<$Res> {
  factory _$DetailModelCopyWith(_DetailModel value, $Res Function(_DetailModel) _then) = __$DetailModelCopyWithImpl;
@override @useResult
$Res call({
 String fullName, String university, String major, String semester, List<String> usualStudySession, List<String> usualStudyTime, List<String> preferredStudyStyles, List<String> oftenProcrastinate, num targetGPA, List<String> mainGoals, List<String> desiredAIStyles, String? classScheduleUrl
});




}
/// @nodoc
class __$DetailModelCopyWithImpl<$Res>
    implements _$DetailModelCopyWith<$Res> {
  __$DetailModelCopyWithImpl(this._self, this._then);

  final _DetailModel _self;
  final $Res Function(_DetailModel) _then;

/// Create a copy of DetailModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fullName = null,Object? university = null,Object? major = null,Object? semester = null,Object? usualStudySession = null,Object? usualStudyTime = null,Object? preferredStudyStyles = null,Object? oftenProcrastinate = null,Object? targetGPA = null,Object? mainGoals = null,Object? desiredAIStyles = null,Object? classScheduleUrl = freezed,}) {
  return _then(_DetailModel(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,university: null == university ? _self.university : university // ignore: cast_nullable_to_non_nullable
as String,major: null == major ? _self.major : major // ignore: cast_nullable_to_non_nullable
as String,semester: null == semester ? _self.semester : semester // ignore: cast_nullable_to_non_nullable
as String,usualStudySession: null == usualStudySession ? _self._usualStudySession : usualStudySession // ignore: cast_nullable_to_non_nullable
as List<String>,usualStudyTime: null == usualStudyTime ? _self._usualStudyTime : usualStudyTime // ignore: cast_nullable_to_non_nullable
as List<String>,preferredStudyStyles: null == preferredStudyStyles ? _self._preferredStudyStyles : preferredStudyStyles // ignore: cast_nullable_to_non_nullable
as List<String>,oftenProcrastinate: null == oftenProcrastinate ? _self._oftenProcrastinate : oftenProcrastinate // ignore: cast_nullable_to_non_nullable
as List<String>,targetGPA: null == targetGPA ? _self.targetGPA : targetGPA // ignore: cast_nullable_to_non_nullable
as num,mainGoals: null == mainGoals ? _self._mainGoals : mainGoals // ignore: cast_nullable_to_non_nullable
as List<String>,desiredAIStyles: null == desiredAIStyles ? _self._desiredAIStyles : desiredAIStyles // ignore: cast_nullable_to_non_nullable
as List<String>,classScheduleUrl: freezed == classScheduleUrl ? _self.classScheduleUrl : classScheduleUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
