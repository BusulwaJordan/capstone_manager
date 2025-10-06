// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Project {

 String get projectId; String get programId; String get facilityId; String get title; String get natureOfProject; String get description; String get innovationFocus; String get prototypeStage; String get testingRequirements; String get commercializationPlan; DateTime? get startDate; DateTime? get endDate; DateTime? get createdAt;
/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectCopyWith<Project> get copyWith => _$ProjectCopyWithImpl<Project>(this as Project, _$identity);

  /// Serializes this Project to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Project&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.programId, programId) || other.programId == programId)&&(identical(other.facilityId, facilityId) || other.facilityId == facilityId)&&(identical(other.title, title) || other.title == title)&&(identical(other.natureOfProject, natureOfProject) || other.natureOfProject == natureOfProject)&&(identical(other.description, description) || other.description == description)&&(identical(other.innovationFocus, innovationFocus) || other.innovationFocus == innovationFocus)&&(identical(other.prototypeStage, prototypeStage) || other.prototypeStage == prototypeStage)&&(identical(other.testingRequirements, testingRequirements) || other.testingRequirements == testingRequirements)&&(identical(other.commercializationPlan, commercializationPlan) || other.commercializationPlan == commercializationPlan)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,projectId,programId,facilityId,title,natureOfProject,description,innovationFocus,prototypeStage,testingRequirements,commercializationPlan,startDate,endDate,createdAt);

@override
String toString() {
  return 'Project(projectId: $projectId, programId: $programId, facilityId: $facilityId, title: $title, natureOfProject: $natureOfProject, description: $description, innovationFocus: $innovationFocus, prototypeStage: $prototypeStage, testingRequirements: $testingRequirements, commercializationPlan: $commercializationPlan, startDate: $startDate, endDate: $endDate, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ProjectCopyWith<$Res>  {
  factory $ProjectCopyWith(Project value, $Res Function(Project) _then) = _$ProjectCopyWithImpl;
@useResult
$Res call({
 String projectId, String programId, String facilityId, String title, String natureOfProject, String description, String innovationFocus, String prototypeStage, String testingRequirements, String commercializationPlan, DateTime? startDate, DateTime? endDate, DateTime? createdAt
});




}
/// @nodoc
class _$ProjectCopyWithImpl<$Res>
    implements $ProjectCopyWith<$Res> {
  _$ProjectCopyWithImpl(this._self, this._then);

  final Project _self;
  final $Res Function(Project) _then;

/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? projectId = null,Object? programId = null,Object? facilityId = null,Object? title = null,Object? natureOfProject = null,Object? description = null,Object? innovationFocus = null,Object? prototypeStage = null,Object? testingRequirements = null,Object? commercializationPlan = null,Object? startDate = freezed,Object? endDate = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,programId: null == programId ? _self.programId : programId // ignore: cast_nullable_to_non_nullable
as String,facilityId: null == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,natureOfProject: null == natureOfProject ? _self.natureOfProject : natureOfProject // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,innovationFocus: null == innovationFocus ? _self.innovationFocus : innovationFocus // ignore: cast_nullable_to_non_nullable
as String,prototypeStage: null == prototypeStage ? _self.prototypeStage : prototypeStage // ignore: cast_nullable_to_non_nullable
as String,testingRequirements: null == testingRequirements ? _self.testingRequirements : testingRequirements // ignore: cast_nullable_to_non_nullable
as String,commercializationPlan: null == commercializationPlan ? _self.commercializationPlan : commercializationPlan // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Project].
extension ProjectPatterns on Project {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Project value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Project() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Project value)  $default,){
final _that = this;
switch (_that) {
case _Project():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Project value)?  $default,){
final _that = this;
switch (_that) {
case _Project() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String projectId,  String programId,  String facilityId,  String title,  String natureOfProject,  String description,  String innovationFocus,  String prototypeStage,  String testingRequirements,  String commercializationPlan,  DateTime? startDate,  DateTime? endDate,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Project() when $default != null:
return $default(_that.projectId,_that.programId,_that.facilityId,_that.title,_that.natureOfProject,_that.description,_that.innovationFocus,_that.prototypeStage,_that.testingRequirements,_that.commercializationPlan,_that.startDate,_that.endDate,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String projectId,  String programId,  String facilityId,  String title,  String natureOfProject,  String description,  String innovationFocus,  String prototypeStage,  String testingRequirements,  String commercializationPlan,  DateTime? startDate,  DateTime? endDate,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Project():
return $default(_that.projectId,_that.programId,_that.facilityId,_that.title,_that.natureOfProject,_that.description,_that.innovationFocus,_that.prototypeStage,_that.testingRequirements,_that.commercializationPlan,_that.startDate,_that.endDate,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String projectId,  String programId,  String facilityId,  String title,  String natureOfProject,  String description,  String innovationFocus,  String prototypeStage,  String testingRequirements,  String commercializationPlan,  DateTime? startDate,  DateTime? endDate,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Project() when $default != null:
return $default(_that.projectId,_that.programId,_that.facilityId,_that.title,_that.natureOfProject,_that.description,_that.innovationFocus,_that.prototypeStage,_that.testingRequirements,_that.commercializationPlan,_that.startDate,_that.endDate,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Project implements Project {
  const _Project({required this.projectId, required this.programId, required this.facilityId, required this.title, required this.natureOfProject, required this.description, required this.innovationFocus, required this.prototypeStage, required this.testingRequirements, required this.commercializationPlan, this.startDate, this.endDate, this.createdAt});
  factory _Project.fromJson(Map<String, dynamic> json) => _$ProjectFromJson(json);

@override final  String projectId;
@override final  String programId;
@override final  String facilityId;
@override final  String title;
@override final  String natureOfProject;
@override final  String description;
@override final  String innovationFocus;
@override final  String prototypeStage;
@override final  String testingRequirements;
@override final  String commercializationPlan;
@override final  DateTime? startDate;
@override final  DateTime? endDate;
@override final  DateTime? createdAt;

/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProjectCopyWith<_Project> get copyWith => __$ProjectCopyWithImpl<_Project>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProjectToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Project&&(identical(other.projectId, projectId) || other.projectId == projectId)&&(identical(other.programId, programId) || other.programId == programId)&&(identical(other.facilityId, facilityId) || other.facilityId == facilityId)&&(identical(other.title, title) || other.title == title)&&(identical(other.natureOfProject, natureOfProject) || other.natureOfProject == natureOfProject)&&(identical(other.description, description) || other.description == description)&&(identical(other.innovationFocus, innovationFocus) || other.innovationFocus == innovationFocus)&&(identical(other.prototypeStage, prototypeStage) || other.prototypeStage == prototypeStage)&&(identical(other.testingRequirements, testingRequirements) || other.testingRequirements == testingRequirements)&&(identical(other.commercializationPlan, commercializationPlan) || other.commercializationPlan == commercializationPlan)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,projectId,programId,facilityId,title,natureOfProject,description,innovationFocus,prototypeStage,testingRequirements,commercializationPlan,startDate,endDate,createdAt);

@override
String toString() {
  return 'Project(projectId: $projectId, programId: $programId, facilityId: $facilityId, title: $title, natureOfProject: $natureOfProject, description: $description, innovationFocus: $innovationFocus, prototypeStage: $prototypeStage, testingRequirements: $testingRequirements, commercializationPlan: $commercializationPlan, startDate: $startDate, endDate: $endDate, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ProjectCopyWith<$Res> implements $ProjectCopyWith<$Res> {
  factory _$ProjectCopyWith(_Project value, $Res Function(_Project) _then) = __$ProjectCopyWithImpl;
@override @useResult
$Res call({
 String projectId, String programId, String facilityId, String title, String natureOfProject, String description, String innovationFocus, String prototypeStage, String testingRequirements, String commercializationPlan, DateTime? startDate, DateTime? endDate, DateTime? createdAt
});




}
/// @nodoc
class __$ProjectCopyWithImpl<$Res>
    implements _$ProjectCopyWith<$Res> {
  __$ProjectCopyWithImpl(this._self, this._then);

  final _Project _self;
  final $Res Function(_Project) _then;

/// Create a copy of Project
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? projectId = null,Object? programId = null,Object? facilityId = null,Object? title = null,Object? natureOfProject = null,Object? description = null,Object? innovationFocus = null,Object? prototypeStage = null,Object? testingRequirements = null,Object? commercializationPlan = null,Object? startDate = freezed,Object? endDate = freezed,Object? createdAt = freezed,}) {
  return _then(_Project(
projectId: null == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String,programId: null == programId ? _self.programId : programId // ignore: cast_nullable_to_non_nullable
as String,facilityId: null == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,natureOfProject: null == natureOfProject ? _self.natureOfProject : natureOfProject // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,innovationFocus: null == innovationFocus ? _self.innovationFocus : innovationFocus // ignore: cast_nullable_to_non_nullable
as String,prototypeStage: null == prototypeStage ? _self.prototypeStage : prototypeStage // ignore: cast_nullable_to_non_nullable
as String,testingRequirements: null == testingRequirements ? _self.testingRequirements : testingRequirements // ignore: cast_nullable_to_non_nullable
as String,commercializationPlan: null == commercializationPlan ? _self.commercializationPlan : commercializationPlan // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
