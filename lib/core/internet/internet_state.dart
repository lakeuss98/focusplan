part of 'internet_cubit.dart';

//import 'internet_cubit.dart';

@freezed
abstract class InternetState with _$InternetState {
  const factory InternetState({
    @Default(false) bool isOnline,
    @Default(false) bool displayOnlineOnlyInApp,
    @Default(InternetStatus.initial) InternetStatus status,
    @Default(ConnectivityResult.none) ConnectivityResult actualConnectionType,
  }) = _Initial;
}
