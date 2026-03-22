import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

String? newCustomFunction(
  int? uso,
  int? total,
) {
  if ((total ?? 0) == 0) return '0';
  return ((uso ?? 0) / (total ?? 0) * 100).toStringAsFixed(0);
}

List<String> getUniqueStatus(List<String> docs) {
  if (docs.isEmpty) {
    return ['Todos'];
  }

  final statuses = docs.where((e) => e.isNotEmpty).toSet().toList();

  statuses.sort();
  statuses.insert(0, 'Todos');

  return statuses;
}
