import 'package:flutter/material.dart';

class ResultsData {
  final int percentage;
  final Color color;
  final String feedback;
  final bool isSuccess;

  const ResultsData({
    required this.percentage,
    required this.color,
    required this.feedback,
    required this.isSuccess,
  });
}

