import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:pmu_project/domain/models/card_data.dart';

class HomeState extends Equatable {
  final List<CardData>? data;
  final bool isLoading;

  const HomeState({
    this.data,
    this.isLoading = false,
  });

  HomeState copyWith({List<CardData>? data, bool? isLoading}) => HomeState(data: data ?? this.data, isLoading: isLoading ?? this.isLoading);

  @override
  List<Object?> get props => [data, isLoading];
}