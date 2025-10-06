// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_participant_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProjectParticipant {

 String get projectId; String get participantId; String get roleOnProject; String get skillRole; DateTime? get createdAt;
/// Create a copy of ProjectParticipant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectParticipantCopyWith<ProjectParticipant> get copyWith => _$ProjectParticipantCopyWithImpl<ProjectParticipant>(this as ProjectParticipant, _$identity);

  /// Serializes this ProjectParticipant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectParticipant&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.roleOnProject, roleOnProject) || other.roleOnProject == roleOnProject)&&(identical(other.skillRole, skillRole) || other.skillRole == skillRole)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,projectId,participantId,roleOnProject,skillRole,createdAt);

@override
String toString() {
  return 'ProjectParticipant(projectId: $projectId, participantId: $participantId, roleOnProject: $roleOnProject, skillRole: $skillRole, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ProjectParticipantCopyWith<$Res>  {
  factory $ProjectParticipantCopyWith(ProjectParticipant value, $Res Function(ProjectParticipant) _then) = _$ProjectParticipantCopyWithImpl;
@useResult
$Res call({
 String projectId, String participantId, String roleOnProject, String skillRole, DateTime? createdAt
});




}
/// @nodoc
class _$ProjectParticipantCopyWithImpl<$Res>
    implements $ProjectParticipantCopyWith<$Res> {
  _$ProjectParticipantCopyWithImpl(this._self, this._then);

  final ProjectParticipant _self;
  final $Res Function(ProjectParticipant) _then;

/// Create a copy of ProjectParticipant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? projectId = null,Object? participantId = null,Object? roleOnProject = null,Object? skillRole = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as String,roleOnProject: null == roleOnProject ? _self.roleOnProject : roleOnProject // ignore: cast_nullable_to_non_nullable
as String,skillRole: null == skillRole ? _self.skillRole : skillRole // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProjectParticipant].
extension ProjectParticipantPatterns on ProjectParticipant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProjectParticipant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProjectParticipant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProjectParticipant value)  $default,){
final _that = this;
switch (_that) {
case _ProjectParticipant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProjectParticipant value)?  $default,){
final _that = this;
switch (_that) {
case _ProjectParticipant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String projectId,  String participantId,  String roleOnProject,  String skillRole,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProjectParticipant() when $default != null:
return $default(_that.projectId,_that.participantId,_that.roleOnProject,_that.skillRole,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String projectId,  String participantId,  String roleOnProject,  String skillRole,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _ProjectParticipant():
return $default(_that.projectId,_that.participantId,_that.roleOnProject,_that.skillRole,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String projectId,  String participantId,  String roleOnProject,  String skillRole,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ProjectParticipant() when $default != null:
return $default(_that.projectId,_that.participantId,_that.roleOnProject,_that.skillRole,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProjectParticipant implements ProjectParticipant {
  const _ProjectParticipant({required this.projectId, required this.participantId, required this.roleOnProject, required this.skillRole, this.createdAt});
  factory _ProjectParticipant.fromJson(Map<String, dynamic> json) => _$ProjectParticipantFromJson(json);

@override final  String projectId;
@override final  String participantId;
@override final  String roleOnProject;
@override final  String skillRole;
@override final  DateTime? createdAt;

/// Create a copy of ProjectParticipant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProjectParticipantCopyWith<_ProjectParticipant> get copyWith => __$ProjectParticipantCopyWithImpl<_ProjectParticipant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProjectParticipantToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProjectParticipant&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.roleOnProject, roleOnProject) || other.roleOnProject == roleOnProject)&&(identical(other.skillRole, skillRole) || other.skillRole == skillRole)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,projectId,participantId,roleOnProject,skillRole,createdAt);

@override
String toString() {
  return 'ProjectParticipant(projectId: $projectId, participantId: $participantId, roleOnProject: $roleOnProject, skillRole: $skillRole, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ProjectParticipantCopyWith<$Res> implements $ProjectParticipantCopyWith<$Res> {
  factory _$ProjectParticipantCopyWith(_ProjectParticipant value, $Res Function(_ProjectParticipant) _then) = __$ProjectParticipantCopyWithImpl;
@override @useResult
$Res call({
 String projectId, String participantId, String roleOnProject, String skillRole, DateTime? createdAt
});




}
/// @nodoc
class __$ProjectParticipantCopyWithImpl<$Res>
    implements _$ProjectParticipantCopyWith<$Res> {
  __$ProjectParticipantCopyWithImpl(this._self, this._then);

  final _ProjectParticipant _self;
  final $Res Function(_ProjectParticipant) _then;

/// Create a copy of ProjectParticipant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? projectId = null,Object? participantId = null,Object? roleOnProject = null,Object? skillRole = null,Object? createdAt = freezed,}) {
  return _then(_ProjectParticipant(
projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as String,roleOnProject: null == roleOnProject ? _self.roleOnProject : roleOnProject // ignore: cast_nullable_to_non_nullable
as String,skillRole: null == skillRole ? _self.skillRole : skillRole // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
