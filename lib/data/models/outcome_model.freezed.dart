// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'outcome_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Outcome {

 String get outcomeId; String get projectId; String get title; String get description; String? get artifactLink; String get outcomeType; String? get qualityCertification; String get commercializationStatus; DateTime? get createdAt;
/// Create a copy of Outcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutcomeCopyWith<Outcome> get copyWith => _$OutcomeCopyWithImpl<Outcome>(this as Outcome, _$identity);

  /// Serializes this Outcome to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outcome&&(identical(other.outcomeId, outcomeId) || other.outcomeId == outcomeId)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.artifactLink, artifactLink) || other.artifactLink == artifactLink)&&(identical(other.outcomeType, outcomeType) || other.outcomeType == outcomeType)&&(identical(other.qualityCertification, qualityCertification) || other.qualityCertification == qualityCertification)&&(identical(other.commercializationStatus, commercializationStatus) || other.commercializationStatus == commercializationStatus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,outcomeId,projectId,title,description,artifactLink,outcomeType,qualityCertification,commercializationStatus,createdAt);

@override
String toString() {
  return 'Outcome(outcomeId: $outcomeId, projectId: $projectId, title: $title, description: $description, artifactLink: $artifactLink, outcomeType: $outcomeType, qualityCertification: $qualityCertification, commercializationStatus: $commercializationStatus, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $OutcomeCopyWith<$Res>  {
  factory $OutcomeCopyWith(Outcome value, $Res Function(Outcome) _then) = _$OutcomeCopyWithImpl;
@useResult
$Res call({
 String outcomeId, String projectId, String title, String description, String? artifactLink, String outcomeType, String? qualityCertification, String commercializationStatus, DateTime? createdAt
});




}
/// @nodoc
class _$OutcomeCopyWithImpl<$Res>
    implements $OutcomeCopyWith<$Res> {
  _$OutcomeCopyWithImpl(this._self, this._then);

  final Outcome _self;
  final $Res Function(Outcome) _then;

/// Create a copy of Outcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? outcomeId = null,Object? projectId = null,Object? title = null,Object? description = null,Object? artifactLink = freezed,Object? outcomeType = null,Object? qualityCertification = freezed,Object? commercializationStatus = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
outcomeId: null == outcomeId ? _self.outcomeId : outcomeId // ignore: cast_nullable_to_non_nullable
as String,projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,artifactLink: freezed == artifactLink ? _self.artifactLink : artifactLink // ignore: cast_nullable_to_non_nullable
as String?,outcomeType: null == outcomeType ? _self.outcomeType : outcomeType // ignore: cast_nullable_to_non_nullable
as String,qualityCertification: freezed == qualityCertification ? _self.qualityCertification : qualityCertification // ignore: cast_nullable_to_non_nullable
as String?,commercializationStatus: null == commercializationStatus ? _self.commercializationStatus : commercializationStatus // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Outcome].
extension OutcomePatterns on Outcome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Outcome value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Outcome() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Outcome value)  $default,){
final _that = this;
switch (_that) {
case _Outcome():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Outcome value)?  $default,){
final _that = this;
switch (_that) {
case _Outcome() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String outcomeId,  String projectId,  String title,  String description,  String? artifactLink,  String outcomeType,  String? qualityCertification,  String commercializationStatus,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Outcome() when $default != null:
return $default(_that.outcomeId,_that.projectId,_that.title,_that.description,_that.artifactLink,_that.outcomeType,_that.qualityCertification,_that.commercializationStatus,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String outcomeId,  String projectId,  String title,  String description,  String? artifactLink,  String outcomeType,  String? qualityCertification,  String commercializationStatus,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Outcome():
return $default(_that.outcomeId,_that.projectId,_that.title,_that.description,_that.artifactLink,_that.outcomeType,_that.qualityCertification,_that.commercializationStatus,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String outcomeId,  String projectId,  String title,  String description,  String? artifactLink,  String outcomeType,  String? qualityCertification,  String commercializationStatus,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Outcome() when $default != null:
return $default(_that.outcomeId,_that.projectId,_that.title,_that.description,_that.artifactLink,_that.outcomeType,_that.qualityCertification,_that.commercializationStatus,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Outcome implements Outcome {
  const _Outcome({required this.outcomeId, required this.projectId, required this.title, required this.description, this.artifactLink, required this.outcomeType, this.qualityCertification, required this.commercializationStatus, this.createdAt});
  factory _Outcome.fromJson(Map<String, dynamic> json) => _$OutcomeFromJson(json);

@override final  String outcomeId;
@override final  String projectId;
@override final  String title;
@override final  String description;
@override final  String? artifactLink;
@override final  String outcomeType;
@override final  String? qualityCertification;
@override final  String commercializationStatus;
@override final  DateTime? createdAt;

/// Create a copy of Outcome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutcomeCopyWith<_Outcome> get copyWith => __$OutcomeCopyWithImpl<_Outcome>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OutcomeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Outcome&&(identical(other.outcomeId, outcomeId) || other.outcomeId == outcomeId)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.artifactLink, artifactLink) || other.artifactLink == artifactLink)&&(identical(other.outcomeType, outcomeType) || other.outcomeType == outcomeType)&&(identical(other.qualityCertification, qualityCertification) || other.qualityCertification == qualityCertification)&&(identical(other.commercializationStatus, commercializationStatus) || other.commercializationStatus == commercializationStatus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,outcomeId,projectId,title,description,artifactLink,outcomeType,qualityCertification,commercializationStatus,createdAt);

@override
String toString() {
  return 'Outcome(outcomeId: $outcomeId, projectId: $projectId, title: $title, description: $description, artifactLink: $artifactLink, outcomeType: $outcomeType, qualityCertification: $qualityCertification, commercializationStatus: $commercializationStatus, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$OutcomeCopyWith<$Res> implements $OutcomeCopyWith<$Res> {
  factory _$OutcomeCopyWith(_Outcome value, $Res Function(_Outcome) _then) = __$OutcomeCopyWithImpl;
@override @useResult
$Res call({
 String outcomeId, String projectId, String title, String description, String? artifactLink, String outcomeType, String? qualityCertification, String commercializationStatus, DateTime? createdAt
});




}
/// @nodoc
class __$OutcomeCopyWithImpl<$Res>
    implements _$OutcomeCopyWith<$Res> {
  __$OutcomeCopyWithImpl(this._self, this._then);

  final _Outcome _self;
  final $Res Function(_Outcome) _then;

/// Create a copy of Outcome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? outcomeId = null,Object? projectId = null,Object? title = null,Object? description = null,Object? artifactLink = freezed,Object? outcomeType = null,Object? qualityCertification = freezed,Object? commercializationStatus = null,Object? createdAt = freezed,}) {
  return _then(_Outcome(
outcomeId: null == outcomeId ? _self.outcomeId : outcomeId // ignore: cast_nullable_to_non_nullable
as String,projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,artifactLink: freezed == artifactLink ? _self.artifactLink : artifactLink // ignore: cast_nullable_to_non_nullable
as String?,outcomeType: null == outcomeType ? _self.outcomeType : outcomeType // ignore: cast_nullable_to_non_nullable
as String,qualityCertification: freezed == qualityCertification ? _self.qualityCertification : qualityCertification // ignore: cast_nullable_to_non_nullable
as String?,commercializationStatus: null == commercializationStatus ? _self.commercializationStatus : commercializationStatus // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
