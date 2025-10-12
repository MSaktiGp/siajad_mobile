// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'focus_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FocusModel {

 bool get focusMode; bool get blockApp; bool get enableMusic; bool get isCountdown;
/// Create a copy of FocusModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FocusModelCopyWith<FocusModel> get copyWith => _$FocusModelCopyWithImpl<FocusModel>(this as FocusModel, _$identity);

  /// Serializes this FocusModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FocusModel&&(identical(other.focusMode, focusMode) || other.focusMode == focusMode)&&(identical(other.blockApp, blockApp) || other.blockApp == blockApp)&&(identical(other.enableMusic, enableMusic) || other.enableMusic == enableMusic)&&(identical(other.isCountdown, isCountdown) || other.isCountdown == isCountdown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,focusMode,blockApp,enableMusic,isCountdown);

@override
String toString() {
  return 'FocusModel(focusMode: $focusMode, blockApp: $blockApp, enableMusic: $enableMusic, isCountdown: $isCountdown)';
}


}

/// @nodoc
abstract mixin class $FocusModelCopyWith<$Res>  {
  factory $FocusModelCopyWith(FocusModel value, $Res Function(FocusModel) _then) = _$FocusModelCopyWithImpl;
@useResult
$Res call({
 bool focusMode, bool blockApp, bool enableMusic, bool isCountdown
});




}
/// @nodoc
class _$FocusModelCopyWithImpl<$Res>
    implements $FocusModelCopyWith<$Res> {
  _$FocusModelCopyWithImpl(this._self, this._then);

  final FocusModel _self;
  final $Res Function(FocusModel) _then;

/// Create a copy of FocusModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? focusMode = null,Object? blockApp = null,Object? enableMusic = null,Object? isCountdown = null,}) {
  return _then(_self.copyWith(
focusMode: null == focusMode ? _self.focusMode : focusMode // ignore: cast_nullable_to_non_nullable
as bool,blockApp: null == blockApp ? _self.blockApp : blockApp // ignore: cast_nullable_to_non_nullable
as bool,enableMusic: null == enableMusic ? _self.enableMusic : enableMusic // ignore: cast_nullable_to_non_nullable
as bool,isCountdown: null == isCountdown ? _self.isCountdown : isCountdown // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FocusModel].
extension FocusModelPatterns on FocusModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FocusModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FocusModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FocusModel value)  $default,){
final _that = this;
switch (_that) {
case _FocusModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FocusModel value)?  $default,){
final _that = this;
switch (_that) {
case _FocusModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool focusMode,  bool blockApp,  bool enableMusic,  bool isCountdown)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FocusModel() when $default != null:
return $default(_that.focusMode,_that.blockApp,_that.enableMusic,_that.isCountdown);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool focusMode,  bool blockApp,  bool enableMusic,  bool isCountdown)  $default,) {final _that = this;
switch (_that) {
case _FocusModel():
return $default(_that.focusMode,_that.blockApp,_that.enableMusic,_that.isCountdown);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool focusMode,  bool blockApp,  bool enableMusic,  bool isCountdown)?  $default,) {final _that = this;
switch (_that) {
case _FocusModel() when $default != null:
return $default(_that.focusMode,_that.blockApp,_that.enableMusic,_that.isCountdown);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FocusModel implements FocusModel {
  const _FocusModel({required this.focusMode, required this.blockApp, required this.enableMusic, required this.isCountdown});
  factory _FocusModel.fromJson(Map<String, dynamic> json) => _$FocusModelFromJson(json);

@override final  bool focusMode;
@override final  bool blockApp;
@override final  bool enableMusic;
@override final  bool isCountdown;

/// Create a copy of FocusModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FocusModelCopyWith<_FocusModel> get copyWith => __$FocusModelCopyWithImpl<_FocusModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FocusModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FocusModel&&(identical(other.focusMode, focusMode) || other.focusMode == focusMode)&&(identical(other.blockApp, blockApp) || other.blockApp == blockApp)&&(identical(other.enableMusic, enableMusic) || other.enableMusic == enableMusic)&&(identical(other.isCountdown, isCountdown) || other.isCountdown == isCountdown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,focusMode,blockApp,enableMusic,isCountdown);

@override
String toString() {
  return 'FocusModel(focusMode: $focusMode, blockApp: $blockApp, enableMusic: $enableMusic, isCountdown: $isCountdown)';
}


}

/// @nodoc
abstract mixin class _$FocusModelCopyWith<$Res> implements $FocusModelCopyWith<$Res> {
  factory _$FocusModelCopyWith(_FocusModel value, $Res Function(_FocusModel) _then) = __$FocusModelCopyWithImpl;
@override @useResult
$Res call({
 bool focusMode, bool blockApp, bool enableMusic, bool isCountdown
});




}
/// @nodoc
class __$FocusModelCopyWithImpl<$Res>
    implements _$FocusModelCopyWith<$Res> {
  __$FocusModelCopyWithImpl(this._self, this._then);

  final _FocusModel _self;
  final $Res Function(_FocusModel) _then;

/// Create a copy of FocusModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? focusMode = null,Object? blockApp = null,Object? enableMusic = null,Object? isCountdown = null,}) {
  return _then(_FocusModel(
focusMode: null == focusMode ? _self.focusMode : focusMode // ignore: cast_nullable_to_non_nullable
as bool,blockApp: null == blockApp ? _self.blockApp : blockApp // ignore: cast_nullable_to_non_nullable
as bool,enableMusic: null == enableMusic ? _self.enableMusic : enableMusic // ignore: cast_nullable_to_non_nullable
as bool,isCountdown: null == isCountdown ? _self.isCountdown : isCountdown // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SessionModel {

@TimestampConverter() DateTime get date; int get focusedSeconds; String get uid;
/// Create a copy of SessionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionModelCopyWith<SessionModel> get copyWith => _$SessionModelCopyWithImpl<SessionModel>(this as SessionModel, _$identity);

  /// Serializes this SessionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionModel&&(identical(other.date, date) || other.date == date)&&(identical(other.focusedSeconds, focusedSeconds) || other.focusedSeconds == focusedSeconds)&&(identical(other.uid, uid) || other.uid == uid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,focusedSeconds,uid);

@override
String toString() {
  return 'SessionModel(date: $date, focusedSeconds: $focusedSeconds, uid: $uid)';
}


}

/// @nodoc
abstract mixin class $SessionModelCopyWith<$Res>  {
  factory $SessionModelCopyWith(SessionModel value, $Res Function(SessionModel) _then) = _$SessionModelCopyWithImpl;
@useResult
$Res call({
@TimestampConverter() DateTime date, int focusedSeconds, String uid
});




}
/// @nodoc
class _$SessionModelCopyWithImpl<$Res>
    implements $SessionModelCopyWith<$Res> {
  _$SessionModelCopyWithImpl(this._self, this._then);

  final SessionModel _self;
  final $Res Function(SessionModel) _then;

/// Create a copy of SessionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? focusedSeconds = null,Object? uid = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,focusedSeconds: null == focusedSeconds ? _self.focusedSeconds : focusedSeconds // ignore: cast_nullable_to_non_nullable
as int,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionModel].
extension SessionModelPatterns on SessionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionModel value)  $default,){
final _that = this;
switch (_that) {
case _SessionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionModel value)?  $default,){
final _that = this;
switch (_that) {
case _SessionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@TimestampConverter()  DateTime date,  int focusedSeconds,  String uid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionModel() when $default != null:
return $default(_that.date,_that.focusedSeconds,_that.uid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@TimestampConverter()  DateTime date,  int focusedSeconds,  String uid)  $default,) {final _that = this;
switch (_that) {
case _SessionModel():
return $default(_that.date,_that.focusedSeconds,_that.uid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@TimestampConverter()  DateTime date,  int focusedSeconds,  String uid)?  $default,) {final _that = this;
switch (_that) {
case _SessionModel() when $default != null:
return $default(_that.date,_that.focusedSeconds,_that.uid);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionModel implements SessionModel {
  const _SessionModel({@TimestampConverter() required this.date, required this.focusedSeconds, required this.uid});
  factory _SessionModel.fromJson(Map<String, dynamic> json) => _$SessionModelFromJson(json);

@override@TimestampConverter() final  DateTime date;
@override final  int focusedSeconds;
@override final  String uid;

/// Create a copy of SessionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionModelCopyWith<_SessionModel> get copyWith => __$SessionModelCopyWithImpl<_SessionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionModel&&(identical(other.date, date) || other.date == date)&&(identical(other.focusedSeconds, focusedSeconds) || other.focusedSeconds == focusedSeconds)&&(identical(other.uid, uid) || other.uid == uid));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,focusedSeconds,uid);

@override
String toString() {
  return 'SessionModel(date: $date, focusedSeconds: $focusedSeconds, uid: $uid)';
}


}

/// @nodoc
abstract mixin class _$SessionModelCopyWith<$Res> implements $SessionModelCopyWith<$Res> {
  factory _$SessionModelCopyWith(_SessionModel value, $Res Function(_SessionModel) _then) = __$SessionModelCopyWithImpl;
@override @useResult
$Res call({
@TimestampConverter() DateTime date, int focusedSeconds, String uid
});




}
/// @nodoc
class __$SessionModelCopyWithImpl<$Res>
    implements _$SessionModelCopyWith<$Res> {
  __$SessionModelCopyWithImpl(this._self, this._then);

  final _SessionModel _self;
  final $Res Function(_SessionModel) _then;

/// Create a copy of SessionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? focusedSeconds = null,Object? uid = null,}) {
  return _then(_SessionModel(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,focusedSeconds: null == focusedSeconds ? _self.focusedSeconds : focusedSeconds // ignore: cast_nullable_to_non_nullable
as int,uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
