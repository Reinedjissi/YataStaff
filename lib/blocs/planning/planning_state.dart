import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:yatastaff/models/chart_data.dart';

/// 📊 État du BLoC Planning
class PlanningState extends Equatable {
  final bool isLoading;
  final List<ChartData> chartData;
  final double totalDays;

  const PlanningState({
    this.isLoading = false,
    this.chartData = const [],
    this.totalDays = 0,
  });

  PlanningState copyWith({
    bool? isLoading,
    List<ChartData>? chartData,
    double? totalDays,
  }) {
    return PlanningState(
      isLoading: isLoading ?? this.isLoading,
      chartData: chartData ?? this.chartData,
      totalDays: totalDays ?? this.totalDays,
    );
  }

  @override
  List<Object?> get props => [isLoading, chartData, totalDays];
}
