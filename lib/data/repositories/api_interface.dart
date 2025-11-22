import 'package:pmu_project/domain/models/card_data.dart';

abstract class ApiInterface {
  Future<List<CardData>?> loadData();
}