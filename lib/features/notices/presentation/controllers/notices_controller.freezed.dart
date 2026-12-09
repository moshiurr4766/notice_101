// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFeedback {

 int get seq;
/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFeedbackCopyWith<NoticeFeedback> get copyWith => _$NoticeFeedbackCopyWithImpl<NoticeFeedback>(this as NoticeFeedback, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeFeedback;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeedback&&(identical(other.seq, _this.seq) || other.seq == _this.seq));
}


@override
int get hashCode {
  final _this = this as NoticeFeedback;
  return Object.hash(runtimeType,_this.seq);
}

@override
String toString() {
  final _this = this as NoticeFeedback;
  return 'NoticeFeedback(seq: ${_this.seq})';
}


}

/// @nodoc
abstract mixin class $NoticeFeedbackCopyWith<$Res>  {
  factory $NoticeFeedbackCopyWith(NoticeFeedback value, $Res Function(NoticeFeedback) _then) = _$NoticeFeedbackCopyWithImpl;
@useResult
$Res call({
 int seq
});




}
/// @nodoc
class _$NoticeFeedbackCopyWithImpl<$Res>
    implements $NoticeFeedbackCopyWith<$Res> {
  _$NoticeFeedbackCopyWithImpl(this._self, this._then);

  final NoticeFeedback _self;
  final $Res Function(NoticeFeedback) _then;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? seq = null,}) {
  return _then(_self.copyWith(
seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFeedback].
extension NoticeFeedbackPatterns on NoticeFeedback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MarkReadFailedFeedback value)?  markReadFailed,TResult Function( MarkAllFailedFeedback value)?  markAllFailed,TResult Function( RefreshFailedFeedback value)?  refreshFailed,TResult Function( SwipeToggledFeedback value)?  swipeToggled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MarkReadFailedFeedback() when markReadFailed != null:
return markReadFailed(_that);case MarkAllFailedFeedback() when markAllFailed != null:
return markAllFailed(_that);case RefreshFailedFeedback() when refreshFailed != null:
return refreshFailed(_that);case SwipeToggledFeedback() when swipeToggled != null:
return swipeToggled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MarkReadFailedFeedback value)  markReadFailed,required TResult Function( MarkAllFailedFeedback value)  markAllFailed,required TResult Function( RefreshFailedFeedback value)  refreshFailed,required TResult Function( SwipeToggledFeedback value)  swipeToggled,}){
final _that = this;
switch (_that) {
case MarkReadFailedFeedback():
return markReadFailed(_that);case MarkAllFailedFeedback():
return markAllFailed(_that);case RefreshFailedFeedback():
return refreshFailed(_that);case SwipeToggledFeedback():
return swipeToggled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MarkReadFailedFeedback value)?  markReadFailed,TResult? Function( MarkAllFailedFeedback value)?  markAllFailed,TResult? Function( RefreshFailedFeedback value)?  refreshFailed,TResult? Function( SwipeToggledFeedback value)?  swipeToggled,}){
final _that = this;
switch (_that) {
case MarkReadFailedFeedback() when markReadFailed != null:
return markReadFailed(_that);case MarkAllFailedFeedback() when markAllFailed != null:
return markAllFailed(_that);case RefreshFailedFeedback() when refreshFailed != null:
return refreshFailed(_that);case SwipeToggledFeedback() when swipeToggled != null:
return swipeToggled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int seq,  String noticeId)?  markReadFailed,TResult Function( int seq)?  markAllFailed,TResult Function( int seq)?  refreshFailed,TResult Function( int seq,  String noticeId,  bool markedRead)?  swipeToggled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MarkReadFailedFeedback() when markReadFailed != null:
return markReadFailed(_that.seq,_that.noticeId);case MarkAllFailedFeedback() when markAllFailed != null:
return markAllFailed(_that.seq);case RefreshFailedFeedback() when refreshFailed != null:
return refreshFailed(_that.seq);case SwipeToggledFeedback() when swipeToggled != null:
return swipeToggled(_that.seq,_that.noticeId,_that.markedRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int seq,  String noticeId)  markReadFailed,required TResult Function( int seq)  markAllFailed,required TResult Function( int seq)  refreshFailed,required TResult Function( int seq,  String noticeId,  bool markedRead)  swipeToggled,}) {final _that = this;
switch (_that) {
case MarkReadFailedFeedback():
return markReadFailed(_that.seq,_that.noticeId);case MarkAllFailedFeedback():
return markAllFailed(_that.seq);case RefreshFailedFeedback():
return refreshFailed(_that.seq);case SwipeToggledFeedback():
return swipeToggled(_that.seq,_that.noticeId,_that.markedRead);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int seq,  String noticeId)?  markReadFailed,TResult? Function( int seq)?  markAllFailed,TResult? Function( int seq)?  refreshFailed,TResult? Function( int seq,  String noticeId,  bool markedRead)?  swipeToggled,}) {final _that = this;
switch (_that) {
case MarkReadFailedFeedback() when markReadFailed != null:
return markReadFailed(_that.seq,_that.noticeId);case MarkAllFailedFeedback() when markAllFailed != null:
return markAllFailed(_that.seq);case RefreshFailedFeedback() when refreshFailed != null:
return refreshFailed(_that.seq);case SwipeToggledFeedback() when swipeToggled != null:
return swipeToggled(_that.seq,_that.noticeId,_that.markedRead);case _:
  return null;

}
}

}

/// @nodoc


class MarkReadFailedFeedback implements NoticeFeedback {
  const MarkReadFailedFeedback({required this.seq, required this.noticeId});
  

@override final  int seq;
 final  String noticeId;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkReadFailedFeedbackCopyWith<MarkReadFailedFeedback> get copyWith => _$MarkReadFailedFeedbackCopyWithImpl<MarkReadFailedFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkReadFailedFeedback&&(identical(other.seq, seq) || other.seq == seq)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,seq,noticeId);
}

@override
String toString() {
    return 'NoticeFeedback.markReadFailed(seq: $seq, noticeId: $noticeId)';
}


}

/// @nodoc
abstract mixin class $MarkReadFailedFeedbackCopyWith<$Res> implements $NoticeFeedbackCopyWith<$Res> {
  factory $MarkReadFailedFeedbackCopyWith(MarkReadFailedFeedback value, $Res Function(MarkReadFailedFeedback) _then) = _$MarkReadFailedFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int seq, String noticeId
});




}
/// @nodoc
class _$MarkReadFailedFeedbackCopyWithImpl<$Res>
    implements $MarkReadFailedFeedbackCopyWith<$Res> {
  _$MarkReadFailedFeedbackCopyWithImpl(this._self, this._then);

  final MarkReadFailedFeedback _self;
  final $Res Function(MarkReadFailedFeedback) _then;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? seq = null,Object? noticeId = null,}) {
  return _then(MarkReadFailedFeedback(
seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MarkAllFailedFeedback implements NoticeFeedback {
  const MarkAllFailedFeedback({required this.seq});
  

@override final  int seq;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkAllFailedFeedbackCopyWith<MarkAllFailedFeedback> get copyWith => _$MarkAllFailedFeedbackCopyWithImpl<MarkAllFailedFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkAllFailedFeedback&&(identical(other.seq, seq) || other.seq == seq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,seq);
}

@override
String toString() {
    return 'NoticeFeedback.markAllFailed(seq: $seq)';
}


}

/// @nodoc
abstract mixin class $MarkAllFailedFeedbackCopyWith<$Res> implements $NoticeFeedbackCopyWith<$Res> {
  factory $MarkAllFailedFeedbackCopyWith(MarkAllFailedFeedback value, $Res Function(MarkAllFailedFeedback) _then) = _$MarkAllFailedFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int seq
});




}
/// @nodoc
class _$MarkAllFailedFeedbackCopyWithImpl<$Res>
    implements $MarkAllFailedFeedbackCopyWith<$Res> {
  _$MarkAllFailedFeedbackCopyWithImpl(this._self, this._then);

  final MarkAllFailedFeedback _self;
  final $Res Function(MarkAllFailedFeedback) _then;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? seq = null,}) {
  return _then(MarkAllFailedFeedback(
seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class RefreshFailedFeedback implements NoticeFeedback {
  const RefreshFailedFeedback({required this.seq});
  

@override final  int seq;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefreshFailedFeedbackCopyWith<RefreshFailedFeedback> get copyWith => _$RefreshFailedFeedbackCopyWithImpl<RefreshFailedFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshFailedFeedback&&(identical(other.seq, seq) || other.seq == seq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,seq);
}

@override
String toString() {
    return 'NoticeFeedback.refreshFailed(seq: $seq)';
}


}

/// @nodoc
abstract mixin class $RefreshFailedFeedbackCopyWith<$Res> implements $NoticeFeedbackCopyWith<$Res> {
  factory $RefreshFailedFeedbackCopyWith(RefreshFailedFeedback value, $Res Function(RefreshFailedFeedback) _then) = _$RefreshFailedFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int seq
});




}
/// @nodoc
class _$RefreshFailedFeedbackCopyWithImpl<$Res>
    implements $RefreshFailedFeedbackCopyWith<$Res> {
  _$RefreshFailedFeedbackCopyWithImpl(this._self, this._then);

  final RefreshFailedFeedback _self;
  final $Res Function(RefreshFailedFeedback) _then;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? seq = null,}) {
  return _then(RefreshFailedFeedback(
seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SwipeToggledFeedback implements NoticeFeedback {
  const SwipeToggledFeedback({required this.seq, required this.noticeId, required this.markedRead});
  

@override final  int seq;
 final  String noticeId;
 final  bool markedRead;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SwipeToggledFeedbackCopyWith<SwipeToggledFeedback> get copyWith => _$SwipeToggledFeedbackCopyWithImpl<SwipeToggledFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SwipeToggledFeedback&&(identical(other.seq, seq) || other.seq == seq)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.markedRead, markedRead) || other.markedRead == markedRead));
}


@override
int get hashCode {
    return Object.hash(runtimeType,seq,noticeId,markedRead);
}

@override
String toString() {
    return 'NoticeFeedback.swipeToggled(seq: $seq, noticeId: $noticeId, markedRead: $markedRead)';
}


}

/// @nodoc
abstract mixin class $SwipeToggledFeedbackCopyWith<$Res> implements $NoticeFeedbackCopyWith<$Res> {
  factory $SwipeToggledFeedbackCopyWith(SwipeToggledFeedback value, $Res Function(SwipeToggledFeedback) _then) = _$SwipeToggledFeedbackCopyWithImpl;
@override @useResult
$Res call({
 int seq, String noticeId, bool markedRead
});




}
/// @nodoc
class _$SwipeToggledFeedbackCopyWithImpl<$Res>
    implements $SwipeToggledFeedbackCopyWith<$Res> {
  _$SwipeToggledFeedbackCopyWithImpl(this._self, this._then);

  final SwipeToggledFeedback _self;
  final $Res Function(SwipeToggledFeedback) _then;

/// Create a copy of NoticeFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? seq = null,Object? noticeId = null,Object? markedRead = null,}) {
  return _then(SwipeToggledFeedback(
seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,noticeId: null == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String,markedRead: null == markedRead ? _self.markedRead : markedRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NoticesViewState {

 DateTime get serverTime; List<Notice> get notices; NoticeFilter get activeFilter; Set<String> get expandedIds; Set<String> get inFlightIds; bool get isMarkingAll; NoticeFeedback? get feedback;
/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesViewStateCopyWith<NoticesViewState> get copyWith => _$NoticesViewStateCopyWithImpl<NoticesViewState>(this as NoticesViewState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticesViewState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesViewState&&(identical(other.serverTime, _this.serverTime) || other.serverTime == _this.serverTime)&&const DeepCollectionEquality().equals(other.notices, _this.notices)&&(identical(other.activeFilter, _this.activeFilter) || other.activeFilter == _this.activeFilter)&&const DeepCollectionEquality().equals(other.expandedIds, _this.expandedIds)&&const DeepCollectionEquality().equals(other.inFlightIds, _this.inFlightIds)&&(identical(other.isMarkingAll, _this.isMarkingAll) || other.isMarkingAll == _this.isMarkingAll)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback));
}


@override
int get hashCode {
  final _this = this as NoticesViewState;
  return Object.hash(runtimeType,_this.serverTime,const DeepCollectionEquality().hash(_this.notices),_this.activeFilter,const DeepCollectionEquality().hash(_this.expandedIds),const DeepCollectionEquality().hash(_this.inFlightIds),_this.isMarkingAll,_this.feedback);
}

@override
String toString() {
  final _this = this as NoticesViewState;
  return 'NoticesViewState(serverTime: ${_this.serverTime}, notices: ${_this.notices}, activeFilter: ${_this.activeFilter}, expandedIds: ${_this.expandedIds}, inFlightIds: ${_this.inFlightIds}, isMarkingAll: ${_this.isMarkingAll}, feedback: ${_this.feedback})';
}


}

/// @nodoc
abstract mixin class $NoticesViewStateCopyWith<$Res>  {
  factory $NoticesViewStateCopyWith(NoticesViewState value, $Res Function(NoticesViewState) _then) = _$NoticesViewStateCopyWithImpl;
@useResult
$Res call({
 DateTime serverTime, List<Notice> notices, NoticeFilter activeFilter, Set<String> expandedIds, Set<String> inFlightIds, bool isMarkingAll, NoticeFeedback? feedback
});


$NoticeFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class _$NoticesViewStateCopyWithImpl<$Res>
    implements $NoticesViewStateCopyWith<$Res> {
  _$NoticesViewStateCopyWithImpl(this._self, this._then);

  final NoticesViewState _self;
  final $Res Function(NoticesViewState) _then;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? serverTime = null,Object? notices = null,Object? activeFilter = null,Object? expandedIds = null,Object? inFlightIds = null,Object? isMarkingAll = null,Object? feedback = freezed,}) {
  return _then(NoticesViewState(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightIds: null == inFlightIds ? _self.inFlightIds : inFlightIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NoticeFeedback?,
  ));
}
/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $NoticeFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesViewState].
extension NoticesViewStatePatterns on NoticesViewState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesViewState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesViewState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesViewState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesViewState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime serverTime,  List<Notice> notices,  NoticeFilter activeFilter,  Set<String> expandedIds,  Set<String> inFlightIds,  bool isMarkingAll,  NoticeFeedback? feedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
return $default(_that.serverTime,_that.notices,_that.activeFilter,_that.expandedIds,_that.inFlightIds,_that.isMarkingAll,_that.feedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime serverTime,  List<Notice> notices,  NoticeFilter activeFilter,  Set<String> expandedIds,  Set<String> inFlightIds,  bool isMarkingAll,  NoticeFeedback? feedback)  $default,) {final _that = this;
switch (_that) {
case _NoticesViewState():
return $default(_that.serverTime,_that.notices,_that.activeFilter,_that.expandedIds,_that.inFlightIds,_that.isMarkingAll,_that.feedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime serverTime,  List<Notice> notices,  NoticeFilter activeFilter,  Set<String> expandedIds,  Set<String> inFlightIds,  bool isMarkingAll,  NoticeFeedback? feedback)?  $default,) {final _that = this;
switch (_that) {
case _NoticesViewState() when $default != null:
return $default(_that.serverTime,_that.notices,_that.activeFilter,_that.expandedIds,_that.inFlightIds,_that.isMarkingAll,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesViewState extends NoticesViewState {
  const _NoticesViewState({required this.serverTime, required  List<Notice> notices, this.activeFilter = NoticeFilter.all,  Set<String> expandedIds = const <String>{},  Set<String> inFlightIds = const <String>{}, this.isMarkingAll = false, this.feedback}): _notices = notices,_expandedIds = expandedIds,_inFlightIds = inFlightIds,super._();
  

@override final  DateTime serverTime;
 final  List<Notice> _notices;
@override List<Notice> get notices {
  if (_notices is EqualUnmodifiableListView) return _notices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notices);
}

@override@JsonKey() final  NoticeFilter activeFilter;
 final  Set<String> _expandedIds;
@override@JsonKey() Set<String> get expandedIds {
  if (_expandedIds is EqualUnmodifiableSetView) return _expandedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedIds);
}

 final  Set<String> _inFlightIds;
@override@JsonKey() Set<String> get inFlightIds {
  if (_inFlightIds is EqualUnmodifiableSetView) return _inFlightIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inFlightIds);
}

@override@JsonKey() final  bool isMarkingAll;
@override final  NoticeFeedback? feedback;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesViewStateCopyWith<_NoticesViewState> get copyWith => __$NoticesViewStateCopyWithImpl<_NoticesViewState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesViewState&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&const DeepCollectionEquality().equals(other.notices, _notices)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&const DeepCollectionEquality().equals(other.expandedIds, _expandedIds)&&const DeepCollectionEquality().equals(other.inFlightIds, _inFlightIds)&&(identical(other.isMarkingAll, isMarkingAll) || other.isMarkingAll == isMarkingAll)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode {
    return Object.hash(runtimeType,serverTime,const DeepCollectionEquality().hash(_notices),activeFilter,const DeepCollectionEquality().hash(_expandedIds),const DeepCollectionEquality().hash(_inFlightIds),isMarkingAll,feedback);
}

@override
String toString() {
    return 'NoticesViewState(serverTime: $serverTime, notices: $notices, activeFilter: $activeFilter, expandedIds: $expandedIds, inFlightIds: $inFlightIds, isMarkingAll: $isMarkingAll, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class _$NoticesViewStateCopyWith<$Res> implements $NoticesViewStateCopyWith<$Res> {
  factory _$NoticesViewStateCopyWith(_NoticesViewState value, $Res Function(_NoticesViewState) _then) = __$NoticesViewStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime serverTime, List<Notice> notices, NoticeFilter activeFilter, Set<String> expandedIds, Set<String> inFlightIds, bool isMarkingAll, NoticeFeedback? feedback
});


@override $NoticeFeedbackCopyWith<$Res>? get feedback;

}
/// @nodoc
class __$NoticesViewStateCopyWithImpl<$Res>
    implements _$NoticesViewStateCopyWith<$Res> {
  __$NoticesViewStateCopyWithImpl(this._self, this._then);

  final _NoticesViewState _self;
  final $Res Function(_NoticesViewState) _then;

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? serverTime = null,Object? notices = null,Object? activeFilter = null,Object? expandedIds = null,Object? inFlightIds = null,Object? isMarkingAll = null,Object? feedback = freezed,}) {
  return _then(_NoticesViewState(
serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,notices: null == notices ? _self._notices : notices // ignore: cast_nullable_to_non_nullable
as List<Notice>,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,expandedIds: null == expandedIds ? _self._expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightIds: null == inFlightIds ? _self._inFlightIds : inFlightIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as NoticeFeedback?,
  ));
}

/// Create a copy of NoticesViewState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackCopyWith<$Res>? get feedback {
    if (_self.feedback == null) {
    return null;
  }

  return $NoticeFeedbackCopyWith<$Res>(_self.feedback!, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}

// dart format on
