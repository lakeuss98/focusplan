import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:focusplan/core/types/types_enum.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

part 'internet_state.dart';
part 'internet_cubit.freezed.dart';

class InternetCubit extends Cubit<InternetState> {
  // ignore: prefer_const_constructors
  InternetCubit() : super(InternetState()) {
    monitorInternetConnection();
  }
  final Connectivity _connectivity = Connectivity();

  late StreamSubscription connectivityStreamSubscription;

  StreamSubscription<List<ConnectivityResult>> monitorInternetConnection() {
    return connectivityStreamSubscription = Connectivity().onConnectivityChanged
        .listen((availableConnectionTypes) {
          if (availableConnectionTypes.contains(ConnectivityResult.mobile)) {
            emit(
              state.copyWith(
                isOnline: true,
                actualConnectionType: ConnectivityResult.mobile,
              ),
            );
          }
          if (availableConnectionTypes.contains(ConnectivityResult.wifi)) {
            emit(
              state.copyWith(
                isOnline: true,
                actualConnectionType: ConnectivityResult.wifi,
              ),
            );
          }
          if (availableConnectionTypes.contains(ConnectivityResult.ethernet)) {
            emit(
              state.copyWith(
                isOnline: true,
                actualConnectionType: ConnectivityResult.ethernet,
              ),
            );
          }
          if (availableConnectionTypes.contains(ConnectivityResult.vpn)) {
            emit(
              state.copyWith(
                isOnline: true,
                actualConnectionType: ConnectivityResult.vpn,
              ),
            );
          }
          if (availableConnectionTypes.contains(ConnectivityResult.bluetooth)) {
            emit(
              state.copyWith(
                isOnline: false,
                actualConnectionType: ConnectivityResult.bluetooth,
              ),
            );
          }
          if (availableConnectionTypes.contains(ConnectivityResult.other)) {
            emit(
              state.copyWith(
                isOnline: true,
                actualConnectionType: ConnectivityResult.other,
              ),
            );
          }
          if (availableConnectionTypes.contains(ConnectivityResult.none)) {
            emit(
              state.copyWith(
                isOnline: false,
                actualConnectionType: ConnectivityResult.none,
              ),
            );
          }
          if (availableConnectionTypes.contains(ConnectivityResult.none)) {
            emit(state.copyWith(status: InternetStatus.disconnected));
          } else {
            emit(state.copyWith(status: InternetStatus.connected));
          }
        });
  }

  void toogleDisplayOnline(bool newValue) {
    emit(state.copyWith(displayOnlineOnlyInApp: newValue));
  }
}
