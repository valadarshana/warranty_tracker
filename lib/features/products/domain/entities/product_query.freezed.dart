// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_query.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthYear {

 int get year; int get month;
/// Create a copy of MonthYear
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthYearCopyWith<MonthYear> get copyWith => _$MonthYearCopyWithImpl<MonthYear>(this as MonthYear, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthYear&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month));
}


@override
int get hashCode => Object.hash(runtimeType,year,month);

@override
String toString() {
  return 'MonthYear(year: $year, month: $month)';
}


}

/// @nodoc
abstract mixin class $MonthYearCopyWith<$Res>  {
  factory $MonthYearCopyWith(MonthYear value, $Res Function(MonthYear) _then) = _$MonthYearCopyWithImpl;
@useResult
$Res call({
 int year, int month
});




}
/// @nodoc
class _$MonthYearCopyWithImpl<$Res>
    implements $MonthYearCopyWith<$Res> {
  _$MonthYearCopyWithImpl(this._self, this._then);

  final MonthYear _self;
  final $Res Function(MonthYear) _then;

/// Create a copy of MonthYear
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,Object? month = null,}) {
  return _then(MonthYear(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthYear].
extension MonthYearPatterns on MonthYear {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthYear value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthYear() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthYear value)  $default,){
final _that = this;
switch (_that) {
case _MonthYear():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthYear value)?  $default,){
final _that = this;
switch (_that) {
case _MonthYear() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int year,  int month)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthYear() when $default != null:
return $default(_that.year,_that.month);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int year,  int month)  $default,) {final _that = this;
switch (_that) {
case _MonthYear():
return $default(_that.year,_that.month);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int year,  int month)?  $default,) {final _that = this;
switch (_that) {
case _MonthYear() when $default != null:
return $default(_that.year,_that.month);case _:
  return null;

}
}

}

/// @nodoc


class _MonthYear implements MonthYear {
  const _MonthYear({required this.year, required this.month});
  

@override final  int year;
@override final  int month;

/// Create a copy of MonthYear
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthYearCopyWith<_MonthYear> get copyWith => __$MonthYearCopyWithImpl<_MonthYear>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthYear&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month));
}


@override
int get hashCode => Object.hash(runtimeType,year,month);

@override
String toString() {
  return 'MonthYear(year: $year, month: $month)';
}


}

/// @nodoc
abstract mixin class _$MonthYearCopyWith<$Res> implements $MonthYearCopyWith<$Res> {
  factory _$MonthYearCopyWith(_MonthYear value, $Res Function(_MonthYear) _then) = __$MonthYearCopyWithImpl;
@override @useResult
$Res call({
 int year, int month
});




}
/// @nodoc
class __$MonthYearCopyWithImpl<$Res>
    implements _$MonthYearCopyWith<$Res> {
  __$MonthYearCopyWithImpl(this._self, this._then);

  final _MonthYear _self;
  final $Res Function(_MonthYear) _then;

/// Create a copy of MonthYear
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? month = null,}) {
  return _then(_MonthYear(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,month: null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$DateRangeFilter {

 DateTime get start; DateTime get end;
/// Create a copy of DateRangeFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DateRangeFilterCopyWith<DateRangeFilter> get copyWith => _$DateRangeFilterCopyWithImpl<DateRangeFilter>(this as DateRangeFilter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DateRangeFilter&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}


@override
int get hashCode => Object.hash(runtimeType,start,end);

@override
String toString() {
  return 'DateRangeFilter(start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class $DateRangeFilterCopyWith<$Res>  {
  factory $DateRangeFilterCopyWith(DateRangeFilter value, $Res Function(DateRangeFilter) _then) = _$DateRangeFilterCopyWithImpl;
@useResult
$Res call({
 DateTime start, DateTime end
});




}
/// @nodoc
class _$DateRangeFilterCopyWithImpl<$Res>
    implements $DateRangeFilterCopyWith<$Res> {
  _$DateRangeFilterCopyWithImpl(this._self, this._then);

  final DateRangeFilter _self;
  final $Res Function(DateRangeFilter) _then;

/// Create a copy of DateRangeFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? end = null,}) {
  return _then(DateRangeFilter(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [DateRangeFilter].
extension DateRangeFilterPatterns on DateRangeFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DateRangeFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DateRangeFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DateRangeFilter value)  $default,){
final _that = this;
switch (_that) {
case _DateRangeFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DateRangeFilter value)?  $default,){
final _that = this;
switch (_that) {
case _DateRangeFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime start,  DateTime end)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DateRangeFilter() when $default != null:
return $default(_that.start,_that.end);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime start,  DateTime end)  $default,) {final _that = this;
switch (_that) {
case _DateRangeFilter():
return $default(_that.start,_that.end);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime start,  DateTime end)?  $default,) {final _that = this;
switch (_that) {
case _DateRangeFilter() when $default != null:
return $default(_that.start,_that.end);case _:
  return null;

}
}

}

/// @nodoc


class _DateRangeFilter implements DateRangeFilter {
  const _DateRangeFilter({required this.start, required this.end});
  

@override final  DateTime start;
@override final  DateTime end;

/// Create a copy of DateRangeFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DateRangeFilterCopyWith<_DateRangeFilter> get copyWith => __$DateRangeFilterCopyWithImpl<_DateRangeFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DateRangeFilter&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}


@override
int get hashCode => Object.hash(runtimeType,start,end);

@override
String toString() {
  return 'DateRangeFilter(start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class _$DateRangeFilterCopyWith<$Res> implements $DateRangeFilterCopyWith<$Res> {
  factory _$DateRangeFilterCopyWith(_DateRangeFilter value, $Res Function(_DateRangeFilter) _then) = __$DateRangeFilterCopyWithImpl;
@override @useResult
$Res call({
 DateTime start, DateTime end
});




}
/// @nodoc
class __$DateRangeFilterCopyWithImpl<$Res>
    implements _$DateRangeFilterCopyWith<$Res> {
  __$DateRangeFilterCopyWithImpl(this._self, this._then);

  final _DateRangeFilter _self;
  final $Res Function(_DateRangeFilter) _then;

/// Create a copy of DateRangeFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? end = null,}) {
  return _then(_DateRangeFilter(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$ProductQuery {

 String get search; StatusFilter get status; MonthYear? get expiryMonth; DateRangeFilter? get expiryRange; ProductCategory? get category; ProductSort get sort; int? get limit;
/// Create a copy of ProductQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductQueryCopyWith<ProductQuery> get copyWith => _$ProductQueryCopyWithImpl<ProductQuery>(this as ProductQuery, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductQuery&&(identical(other.search, search) || other.search == search)&&(identical(other.status, status) || other.status == status)&&(identical(other.expiryMonth, expiryMonth) || other.expiryMonth == expiryMonth)&&(identical(other.expiryRange, expiryRange) || other.expiryRange == expiryRange)&&(identical(other.category, category) || other.category == category)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode => Object.hash(runtimeType,search,status,expiryMonth,expiryRange,category,sort,limit);

@override
String toString() {
  return 'ProductQuery(search: $search, status: $status, expiryMonth: $expiryMonth, expiryRange: $expiryRange, category: $category, sort: $sort, limit: $limit)';
}


}

/// @nodoc
abstract mixin class $ProductQueryCopyWith<$Res>  {
  factory $ProductQueryCopyWith(ProductQuery value, $Res Function(ProductQuery) _then) = _$ProductQueryCopyWithImpl;
@useResult
$Res call({
 String search, StatusFilter status, MonthYear? expiryMonth, DateRangeFilter? expiryRange, ProductCategory? category, ProductSort sort, int? limit
});


$MonthYearCopyWith<$Res>? get expiryMonth;$DateRangeFilterCopyWith<$Res>? get expiryRange;

}
/// @nodoc
class _$ProductQueryCopyWithImpl<$Res>
    implements $ProductQueryCopyWith<$Res> {
  _$ProductQueryCopyWithImpl(this._self, this._then);

  final ProductQuery _self;
  final $Res Function(ProductQuery) _then;

/// Create a copy of ProductQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? search = null,Object? status = null,Object? expiryMonth = freezed,Object? expiryRange = freezed,Object? category = freezed,Object? sort = null,Object? limit = freezed,}) {
  return _then(ProductQuery(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusFilter,expiryMonth: freezed == expiryMonth ? _self.expiryMonth : expiryMonth // ignore: cast_nullable_to_non_nullable
as MonthYear?,expiryRange: freezed == expiryRange ? _self.expiryRange : expiryRange // ignore: cast_nullable_to_non_nullable
as DateRangeFilter?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ProductCategory?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ProductSort,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ProductQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthYearCopyWith<$Res>? get expiryMonth {
    if (_self.expiryMonth == null) {
    return null;
  }

  return $MonthYearCopyWith<$Res>(_self.expiryMonth!, (value) {
    return _then(_self.copyWith(expiryMonth: value));
  });
}/// Create a copy of ProductQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DateRangeFilterCopyWith<$Res>? get expiryRange {
    if (_self.expiryRange == null) {
    return null;
  }

  return $DateRangeFilterCopyWith<$Res>(_self.expiryRange!, (value) {
    return _then(_self.copyWith(expiryRange: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductQuery].
extension ProductQueryPatterns on ProductQuery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductQuery value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductQuery() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductQuery value)  $default,){
final _that = this;
switch (_that) {
case _ProductQuery():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductQuery value)?  $default,){
final _that = this;
switch (_that) {
case _ProductQuery() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String search,  StatusFilter status,  MonthYear? expiryMonth,  DateRangeFilter? expiryRange,  ProductCategory? category,  ProductSort sort,  int? limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductQuery() when $default != null:
return $default(_that.search,_that.status,_that.expiryMonth,_that.expiryRange,_that.category,_that.sort,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String search,  StatusFilter status,  MonthYear? expiryMonth,  DateRangeFilter? expiryRange,  ProductCategory? category,  ProductSort sort,  int? limit)  $default,) {final _that = this;
switch (_that) {
case _ProductQuery():
return $default(_that.search,_that.status,_that.expiryMonth,_that.expiryRange,_that.category,_that.sort,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String search,  StatusFilter status,  MonthYear? expiryMonth,  DateRangeFilter? expiryRange,  ProductCategory? category,  ProductSort sort,  int? limit)?  $default,) {final _that = this;
switch (_that) {
case _ProductQuery() when $default != null:
return $default(_that.search,_that.status,_that.expiryMonth,_that.expiryRange,_that.category,_that.sort,_that.limit);case _:
  return null;

}
}

}

/// @nodoc


class _ProductQuery extends ProductQuery {
  const _ProductQuery({this.search = '', this.status = StatusFilter.all, this.expiryMonth, this.expiryRange, this.category, this.sort = ProductSort.recentlyAdded, this.limit}): super._();
  

@override@JsonKey() final  String search;
@override@JsonKey() final  StatusFilter status;
@override final  MonthYear? expiryMonth;
@override final  DateRangeFilter? expiryRange;
@override final  ProductCategory? category;
@override@JsonKey() final  ProductSort sort;
@override final  int? limit;

/// Create a copy of ProductQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductQueryCopyWith<_ProductQuery> get copyWith => __$ProductQueryCopyWithImpl<_ProductQuery>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductQuery&&(identical(other.search, search) || other.search == search)&&(identical(other.status, status) || other.status == status)&&(identical(other.expiryMonth, expiryMonth) || other.expiryMonth == expiryMonth)&&(identical(other.expiryRange, expiryRange) || other.expiryRange == expiryRange)&&(identical(other.category, category) || other.category == category)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode => Object.hash(runtimeType,search,status,expiryMonth,expiryRange,category,sort,limit);

@override
String toString() {
  return 'ProductQuery(search: $search, status: $status, expiryMonth: $expiryMonth, expiryRange: $expiryRange, category: $category, sort: $sort, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$ProductQueryCopyWith<$Res> implements $ProductQueryCopyWith<$Res> {
  factory _$ProductQueryCopyWith(_ProductQuery value, $Res Function(_ProductQuery) _then) = __$ProductQueryCopyWithImpl;
@override @useResult
$Res call({
 String search, StatusFilter status, MonthYear? expiryMonth, DateRangeFilter? expiryRange, ProductCategory? category, ProductSort sort, int? limit
});


@override $MonthYearCopyWith<$Res>? get expiryMonth;@override $DateRangeFilterCopyWith<$Res>? get expiryRange;

}
/// @nodoc
class __$ProductQueryCopyWithImpl<$Res>
    implements _$ProductQueryCopyWith<$Res> {
  __$ProductQueryCopyWithImpl(this._self, this._then);

  final _ProductQuery _self;
  final $Res Function(_ProductQuery) _then;

/// Create a copy of ProductQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? search = null,Object? status = null,Object? expiryMonth = freezed,Object? expiryRange = freezed,Object? category = freezed,Object? sort = null,Object? limit = freezed,}) {
  return _then(_ProductQuery(
search: null == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusFilter,expiryMonth: freezed == expiryMonth ? _self.expiryMonth : expiryMonth // ignore: cast_nullable_to_non_nullable
as MonthYear?,expiryRange: freezed == expiryRange ? _self.expiryRange : expiryRange // ignore: cast_nullable_to_non_nullable
as DateRangeFilter?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ProductCategory?,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as ProductSort,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ProductQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonthYearCopyWith<$Res>? get expiryMonth {
    if (_self.expiryMonth == null) {
    return null;
  }

  return $MonthYearCopyWith<$Res>(_self.expiryMonth!, (value) {
    return _then(_self.copyWith(expiryMonth: value));
  });
}/// Create a copy of ProductQuery
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DateRangeFilterCopyWith<$Res>? get expiryRange {
    if (_self.expiryRange == null) {
    return null;
  }

  return $DateRangeFilterCopyWith<$Res>(_self.expiryRange!, (value) {
    return _then(_self.copyWith(expiryRange: value));
  });
}
}

// dart format on
