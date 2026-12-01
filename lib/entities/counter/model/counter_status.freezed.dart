// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'counter_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CounterStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounterStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CounterStatus()';
}


}

/// @nodoc
class $CounterStatusCopyWith<$Res>  {
$CounterStatusCopyWith(CounterStatus _, $Res Function(CounterStatus) __);
}


/// Adds pattern-matching-related methods to [CounterStatus].
extension CounterStatusPatterns on CounterStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CounterStopped value)?  stopped,TResult Function( CounterStarting value)?  starting,TResult Function( CounterStarted value)?  started,TResult Function( CounterStatusError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CounterStopped() when stopped != null:
return stopped(_that);case CounterStarting() when starting != null:
return starting(_that);case CounterStarted() when started != null:
return started(_that);case CounterStatusError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CounterStopped value)  stopped,required TResult Function( CounterStarting value)  starting,required TResult Function( CounterStarted value)  started,required TResult Function( CounterStatusError value)  error,}){
final _that = this;
switch (_that) {
case CounterStopped():
return stopped(_that);case CounterStarting():
return starting(_that);case CounterStarted():
return started(_that);case CounterStatusError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CounterStopped value)?  stopped,TResult? Function( CounterStarting value)?  starting,TResult? Function( CounterStarted value)?  started,TResult? Function( CounterStatusError value)?  error,}){
final _that = this;
switch (_that) {
case CounterStopped() when stopped != null:
return stopped(_that);case CounterStarting() when starting != null:
return starting(_that);case CounterStarted() when started != null:
return started(_that);case CounterStatusError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  stopped,TResult Function()?  starting,TResult Function()?  started,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CounterStopped() when stopped != null:
return stopped();case CounterStarting() when starting != null:
return starting();case CounterStarted() when started != null:
return started();case CounterStatusError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  stopped,required TResult Function()  starting,required TResult Function()  started,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case CounterStopped():
return stopped();case CounterStarting():
return starting();case CounterStarted():
return started();case CounterStatusError():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  stopped,TResult? Function()?  starting,TResult? Function()?  started,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case CounterStopped() when stopped != null:
return stopped();case CounterStarting() when starting != null:
return starting();case CounterStarted() when started != null:
return started();case CounterStatusError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class CounterStopped implements CounterStatus {
  const CounterStopped();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounterStopped);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CounterStatus.stopped()';
}


}




/// @nodoc


class CounterStarting implements CounterStatus {
  const CounterStarting();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounterStarting);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CounterStatus.starting()';
}


}




/// @nodoc


class CounterStarted implements CounterStatus {
  const CounterStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounterStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CounterStatus.started()';
}


}




/// @nodoc


class CounterStatusError implements CounterStatus {
  const CounterStatusError(this.message);
  

 final  String message;

/// Create a copy of CounterStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CounterStatusErrorCopyWith<CounterStatusError> get copyWith => _$CounterStatusErrorCopyWithImpl<CounterStatusError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CounterStatusError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'CounterStatus.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $CounterStatusErrorCopyWith<$Res> implements $CounterStatusCopyWith<$Res> {
  factory $CounterStatusErrorCopyWith(CounterStatusError value, $Res Function(CounterStatusError) _then) = _$CounterStatusErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$CounterStatusErrorCopyWithImpl<$Res>
    implements $CounterStatusErrorCopyWith<$Res> {
  _$CounterStatusErrorCopyWithImpl(this._self, this._then);

  final CounterStatusError _self;
  final $Res Function(CounterStatusError) _then;

/// Create a copy of CounterStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(CounterStatusError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
