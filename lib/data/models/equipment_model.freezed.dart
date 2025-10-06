// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Equipment {

 String get equipmentId; String get facilityId; String get name; String get capabilities; String get description; String get inventoryCode; String get usageDomain; String get supportPhase; DateTime? get createdAt;
/// Create a copy of Equipment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentCopyWith<Equipment> get copyWith => _$EquipmentCopyWithImpl<Equipment>(this as Equipment, _$identity);

  /// Serializes this Equipment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Equipment&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.facilityId, facilityId) || other.facilityId == facilityId)&&(identical(other.name, name) || other.name == name)&&(identical(other.capabilities, capabilities) || other.capabilities == capabilities)&&(identical(other.description, description) || other.description == description)&&(identical(other.inventoryCode, inventoryCode) || other.inventoryCode == inventoryCode)&&(identical(other.usageDomain, usageDomain) || other.usageDomain == usageDomain)&&(identical(other.supportPhase, supportPhase) || other.supportPhase == supportPhase)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,equipmentId,facilityId,name,capabilities,description,inventoryCode,usageDomain,supportPhase,createdAt);

@override
String toString() {
  return 'Equipment(equipmentId: $equipmentId, facilityId: $facilityId, name: $name, capabilities: $capabilities, description: $description, inventoryCode: $inventoryCode, usageDomain: $usageDomain, supportPhase: $supportPhase, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $EquipmentCopyWith<$Res>  {
  factory $EquipmentCopyWith(Equipment value, $Res Function(Equipment) _then) = _$EquipmentCopyWithImpl;
@useResult
$Res call({
 String equipmentId, String facilityId, String name, String capabilities, String description, String inventoryCode, String usageDomain, String supportPhase, DateTime? createdAt
});




}
/// @nodoc
class _$EquipmentCopyWithImpl<$Res>
    implements $EquipmentCopyWith<$Res> {
  _$EquipmentCopyWithImpl(this._self, this._then);

  final Equipment _self;
  final $Res Function(Equipment) _then;

/// Create a copy of Equipment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? equipmentId = null,Object? facilityId = null,Object? name = null,Object? capabilities = null,Object? description = null,Object? inventoryCode = null,Object? usageDomain = null,Object? supportPhase = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
equipmentId: null == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String,facilityId: null == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,capabilities: null == capabilities ? _self.capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,inventoryCode: null == inventoryCode ? _self.inventoryCode : inventoryCode // ignore: cast_nullable_to_non_nullable
as String,usageDomain: null == usageDomain ? _self.usageDomain : usageDomain // ignore: cast_nullable_to_non_nullable
as String,supportPhase: null == supportPhase ? _self.supportPhase : supportPhase // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Equipment].
extension EquipmentPatterns on Equipment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Equipment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Equipment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Equipment value)  $default,){
final _that = this;
switch (_that) {
case _Equipment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Equipment value)?  $default,){
final _that = this;
switch (_that) {
case _Equipment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String equipmentId,  String facilityId,  String name,  String capabilities,  String description,  String inventoryCode,  String usageDomain,  String supportPhase,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Equipment() when $default != null:
return $default(_that.equipmentId,_that.facilityId,_that.name,_that.capabilities,_that.description,_that.inventoryCode,_that.usageDomain,_that.supportPhase,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String equipmentId,  String facilityId,  String name,  String capabilities,  String description,  String inventoryCode,  String usageDomain,  String supportPhase,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Equipment():
return $default(_that.equipmentId,_that.facilityId,_that.name,_that.capabilities,_that.description,_that.inventoryCode,_that.usageDomain,_that.supportPhase,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String equipmentId,  String facilityId,  String name,  String capabilities,  String description,  String inventoryCode,  String usageDomain,  String supportPhase,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Equipment() when $default != null:
return $default(_that.equipmentId,_that.facilityId,_that.name,_that.capabilities,_that.description,_that.inventoryCode,_that.usageDomain,_that.supportPhase,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Equipment implements Equipment {
  const _Equipment({required this.equipmentId, required this.facilityId, required this.name, required this.capabilities, required this.description, required this.inventoryCode, required this.usageDomain, required this.supportPhase, this.createdAt});
  factory _Equipment.fromJson(Map<String, dynamic> json) => _$EquipmentFromJson(json);

@override final  String equipmentId;
@override final  String facilityId;
@override final  String name;
@override final  String capabilities;
@override final  String description;
@override final  String inventoryCode;
@override final  String usageDomain;
@override final  String supportPhase;
@override final  DateTime? createdAt;

/// Create a copy of Equipment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentCopyWith<_Equipment> get copyWith => __$EquipmentCopyWithImpl<_Equipment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Equipment&&(identical(other.equipmentId, equipmentId) || other.equipmentId == equipmentId)&&(identical(other.facilityId, facilityId) || other.facilityId == facilityId)&&(identical(other.name, name) || other.name == name)&&(identical(other.capabilities, capabilities) || other.capabilities == capabilities)&&(identical(other.description, description) || other.description == description)&&(identical(other.inventoryCode, inventoryCode) || other.inventoryCode == inventoryCode)&&(identical(other.usageDomain, usageDomain) || other.usageDomain == usageDomain)&&(identical(other.supportPhase, supportPhase) || other.supportPhase == supportPhase)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,equipmentId,facilityId,name,capabilities,description,inventoryCode,usageDomain,supportPhase,createdAt);

@override
String toString() {
  return 'Equipment(equipmentId: $equipmentId, facilityId: $facilityId, name: $name, capabilities: $capabilities, description: $description, inventoryCode: $inventoryCode, usageDomain: $usageDomain, supportPhase: $supportPhase, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$EquipmentCopyWith<$Res> implements $EquipmentCopyWith<$Res> {
  factory _$EquipmentCopyWith(_Equipment value, $Res Function(_Equipment) _then) = __$EquipmentCopyWithImpl;
@override @useResult
$Res call({
 String equipmentId, String facilityId, String name, String capabilities, String description, String inventoryCode, String usageDomain, String supportPhase, DateTime? createdAt
});




}
/// @nodoc
class __$EquipmentCopyWithImpl<$Res>
    implements _$EquipmentCopyWith<$Res> {
  __$EquipmentCopyWithImpl(this._self, this._then);

  final _Equipment _self;
  final $Res Function(_Equipment) _then;

/// Create a copy of Equipment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? equipmentId = null,Object? facilityId = null,Object? name = null,Object? capabilities = null,Object? description = null,Object? inventoryCode = null,Object? usageDomain = null,Object? supportPhase = null,Object? createdAt = freezed,}) {
  return _then(_Equipment(
equipmentId: null == equipmentId ? _self.equipmentId : equipmentId // ignore: cast_nullable_to_non_nullable
as String,facilityId: null == facilityId ? _self.facilityId : facilityId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,capabilities: null == capabilities ? _self.capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,inventoryCode: null == inventoryCode ? _self.inventoryCode : inventoryCode // ignore: cast_nullable_to_non_nullable
as String,usageDomain: null == usageDomain ? _self.usageDomain : usageDomain // ignore: cast_nullable_to_non_nullable
as String,supportPhase: null == supportPhase ? _self.supportPhase : supportPhase // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
