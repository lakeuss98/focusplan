import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

double getHeight(double value, BuildContext context) {
  double size = 0;
  size = (MediaQuery.of(context).size.height * value) / 932;
  return size;
}

double getWidth(double value, BuildContext context) {
  double size = 0;
  size = (MediaQuery.of(context).size.width * value) / 430;
  return size;
}

bool isBottom(ScrollController scrollController) {
  if (!scrollController.hasClients) return false;
  final maxScroll = scrollController.position.maxScrollExtent;
  final currentScroll = scrollController.offset;

  return currentScroll >= (maxScroll * 1);
}

bool containsNonNumeric(String input) {
  final regex = RegExp(r'[^0-9]');
  return regex.hasMatch(input);
}

bool containsOnlyDigits(String text) {
  final RegExp digitsOnly = RegExp(r'^[0-9]+$');
  return digitsOnly.hasMatch(text);
}

bool validateEmail(String text) {
  final RegExp digitsOnly = RegExp(
    r"^[a-zA-Z0-9]+([._%+-]?[a-zA-Z0-9])*@[a-zA-Z0-9]+(\.[a-zA-Z]{2,})+$",
  );
  return digitsOnly.hasMatch(text);
}

bool validatePassword(String text) {
  final RegExp digitsOnly = RegExp(r'^(?=.*[@$!%*#?&])[A-Za-z\d@$!%*#?&]{8,}$');
  return digitsOnly.hasMatch(text);
}

Map<String, dynamic> decodeJwtPayload(String token) {
  final parts = token.split('.');
  if (parts.length != 3) {
    throw Exception('Invalid JWT');
  }

  final payload = parts[1];

  final normalized = base64.normalize(payload);
  final decoded = utf8.decode(base64Url.decode(normalized));

  return jsonDecode(decoded);
}

String formatDate(String inputDate, BuildContext context) {
  DateTime dateTime = DateTime.parse(inputDate);
  String locale = Localizations.localeOf(context).toString();

  String datePart = DateFormat('d MMMM y', locale).format(dateTime);
  String timePart = DateFormat('HH:mm', locale).format(dateTime);

  return '$datePart à $timePart';
}
