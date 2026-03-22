import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _statusSelected = '';
  String get statusSelected => _statusSelected;
  set statusSelected(String value) {
    _statusSelected = value;
  }

  DateTime? _fechaInicioSeleccionada =
      DateTime.fromMillisecondsSinceEpoch(1774161360000);
  DateTime? get fechaInicioSeleccionada => _fechaInicioSeleccionada;
  set fechaInicioSeleccionada(DateTime? value) {
    _fechaInicioSeleccionada = value;
  }

  DateTime? _fechaFinSeleccionada =
      DateTime.fromMillisecondsSinceEpoch(1774161360000);
  DateTime? get fechaFinSeleccionada => _fechaFinSeleccionada;
  set fechaFinSeleccionada(DateTime? value) {
    _fechaFinSeleccionada = value;
  }
}
